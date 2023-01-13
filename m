From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: add package-info-nvim and SchemaStore-nvim
Date: Fri, 13 Jan 2023 10:30:50 +0000
Message-ID: <145110.c1381627699@nixpkgs.nixlore.dev>
In-Reply-To: <145110@nixpkgs.nixlore.dev>
References: <145110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145110#issuecomment-1381627699
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to use [b0o/SchemaStore.nvim](https://github.com/b0o/SchemaStore.nvim) but the README mentions 
```
lspconfig.jsonls.setup {
  settings = {
    json = {
      schemas = require('schemastore').json.schemas(),
      -- see https://github.com/b0o/SchemaStore.nvim/issues/8 for info about
      validate = { enable = true },
    },
  },
}
```
which triggers on startup:
```
Spawning language server with cmd: `vscode-json-language-server` failed. The language server is either not installed, missing from PATH, or not executable.
```
@jlesquembre I wonder how you leverage the plugin, do you have some nix expression to fetch vscode-json-language-server ?
