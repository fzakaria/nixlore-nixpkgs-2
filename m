From: "ursi" <ursi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vimPlugins.markdown-preview-nvim not working
Date: Fri, 10 Sep 2021 00:27:26 +0000
Message-ID: <137239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137239
X-GitHub-Login: ursi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running `:MarkdownPreview` I get the following error (silently, I have to run `:mes` to see it)
```
internal/modules/cjs/loader.js:892
  throw err;
  ^
Error: Cannot find module 'tslib'
Require stack:
- /nix/store/5pvg3ncxdr0iqs8qm8j2163khsrl43y5-vimplugin-markdown-preview-nvim-2021-03-10/share/vim-plugins/markdown-preview-nvim/app/lib/app/index.js
- /nix/store/5pvg3ncxdr0iqs8qm8j2163khsrl43y5-vimplugin-markdown-preview-nvim-2021-03-10/share/vim-plugins/markdown-preview-nvim/app/index.js
    at Function.Module._resolveFilename (internal/modules/cjs/loader.js:889:15)
    at Function.Module._load (internal/modules/cjs/loader.js:745:27)
    at Module.require (internal/modules/cjs/loader.js:961:19)
    at require (internal/modules/cjs/helpers.js:92:18)
    at Object.<anonymous> (/nix/store/5pvg3ncxdr0iqs8qm8j2163khsrl43y5-vimplugin-markdown-preview-nvim-2021-03-10/share/vim-plugins/markdown-preview-nvim/app/lib/app/index.js:3:17)
    at Module._compile (internal/modules/cjs/loader.js:1072:14)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1101:10)
    at Module.load (internal/modules/cjs/loader.js:937:32)
    at Function.Module._load (internal/modules/cjs/loader.js:778:12)
    at Module.require (internal/modules/cjs/loader.js:961:19) {
  code: 'MODULE_NOT_FOUND',
  requireStack: [
    '/nix/store/5pvg3ncxdr0iqs8qm8j2163khsrl43y5-vimplugin-markdown-preview-nvim-2021-03-10/share/vim-plugins/markdown-preview-nvim/app/lib/app/index.js',
    '/nix/store/5pvg3ncxdr0iqs8qm8j2163khsrl43y5-vimplugin-markdown-preview-nvim-2021-03-10/share/vim-plugins/markdown-preview-nvim/app/index.js'
  ]
}
```
building my system with 8d8a28b47b7c41aeb4ad01a2bd8b7d26986c3512

@ing @SuperSandro2000 since you're the last person to touch `generated.nix` and I don't know who specifically to @.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/137239
