From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.markdown-preview-nvim: fix node dependencies
Date: Sun, 03 Oct 2021 01:30:47 +0000
Message-ID: <139827.c932845772@nixpkgs.nixlore.dev>
In-Reply-To: <139827@nixpkgs.nixlore.dev>
References: <139827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139827#issuecomment-932845772
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto 
> could you run a nixpkgs-review on this ?

`nixpkgs-review` result on `x86_64-linux`:
```
49 packages updated:
balanceofsatoshis (10.18.1 → 11.0.0) castnow code codium create-cycle-app deltachat-desktop deltachat-desktop EPGStation fast-cli flexoptix-app iosevka joplin lumo mastodon-bot netlify-cli (6.9.15 → 6.9.24) parity-ui pm2 (5.1.1 → 5.1.2) postcss-cli (8.3.1 → 9.0.1) pulp pyright (1.1.170 → 1.1.171) redoc-cli slack slack spacevim teams teleprompter thelounge timedoctor vimPlugins.coc-explorer (0.18.17 → 0.18.18) vimplugin-coc-json vimplugin-coc-metals vimplugin-coc-prettier vimPlugins.coc-pyright (1.1.170 → 1.1.171) vimplugin-coc-stylelint vimplugin-coc-tslint vimplugin-coc-vetur vimPlugins.coc-vimlsp (0.12.4 → 0.12.5) vimplugin-markdown-preview.nvim vscode vscode-extension-MS-python-vscode-pylance vscode-extension-rust-analyzer vscode-extension-vadimcn-vscode-lldb vscode-with-extensions vscodium yaml-language-server zx commitlint (13.1.0 → 13.2.0) _at_hyperspace_slash_cli _at_nerdwallet_slash_shepherd

3 packages failed to build:
hyperspace-cli netlify-cli timedoctor

44 packages built:
balanceofsatoshis castnow commitlint create-cycle-app deltachat-desktop epgstation fast-cli flexoptix-app iosevka joplin lumo mastodon-bot parity-ui pm2 postcss-cli pulp pyright redoc-cli shepherd slack spacevim teams teleprompter thelounge vimPlugins.coc-explorer vimPlugins.coc-json vimPlugins.coc-metals vimPlugins.coc-prettier vimPlugins.coc-pyright vimPlugins.coc-stylelint vimPlugins.coc-tslint vimPlugins.coc-vetur vimPlugins.coc-vimlsp vimPlugins.markdown-preview-nvim vscode vscode-extensions.matklad.rust-analyzer vscode-extensions.ms-python.vscode-pylance vscode-extensions.vadimcn.vscode-lldb vscode-fhs vscode-with-extensions vscodium vscodium-fhs yaml-language-server zx
```

I confirmed the 3 failed packages are already failed on current `master` so they are unrelated.
Here's the log if someone is interested in it: https://gist.github.com/oxalica/7360da26f14cb2b054571d77a35d894b
