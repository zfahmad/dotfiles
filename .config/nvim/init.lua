local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
    vim.fn.system({
        "git",
        "clone",
        "--filter=blob:none",
        "https://github.com/folke/lazy.nvim.git",
        "--branch=stable", -- latest stable release
        lazypath,
    })
end
vim.opt.rtp:prepend(lazypath)

-- require("vim._core.ui2").enable({
--     enable = true,
--     msg = { -- Options related to the message module.
--         ---@type 'cmd'|'msg' Default message target, either in the
--         ---cmdline or in a separate ephemeral message window.
--         ---@type string|table<string, 'cmd'|'msg'|'pager'> Default message target
--         ---or table mapping |ui-messages| kinds and triggers to a target.
--         targets = "msg",
--         cmd = { -- Options related to messages in the cmdline window.
--             height = 0.5, -- Maximum height while expanded for messages beyond 'cmdheight'.
--         },
--         dialog = { -- Options related to dialog window.
--             height = 0.5, -- Maximum height.
--         },
--         msg = { -- Options related to msg window.
--             height = 0.5, -- Maximum height.
--             timeout = 4000, -- Time a message is visible in the message window.
--         },
--         pager = { -- Options related to message window.
--             height = 1, -- Maximum height.
--         },
--     },
-- })
require("config.keymaps")
require("config.lazy")
require("config.options")
