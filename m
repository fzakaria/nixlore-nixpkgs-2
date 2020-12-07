From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixjson: init at 1.1.1
Date: Mon, 07 Dec 2020 00:01:40 +0000
Message-ID: <106004.c739589203@nixpkgs.nixlore.dev>
In-Reply-To: <106004@nixpkgs.nixlore.dev>
References: <106004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106004#issuecomment-739589203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 106004` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- iosevka
- lumo

  23 packages built:

- bitwarden-cli
- castnow
- emojione
- epgstation
- flood
- gtop
- image_optim
- joplin
- mirakurun
- netlify-cli
- pm2
- ripcord
- tests.writers
- thelounge
- twemoji-color-font
- vimPlugins.coc-metals
- vimPlugins.coc-prettier
- vimPlugins.coc-rust-analyzer
- vimPlugins.coc-stylelint
- vimPlugins.coc-vetur
- vscode-extensions.matklad.rust-analyzer
- vscode-extensions.ms-python.vscode-pylance
- vscode-extensions.vadimcn.vscode-lldb

both builds are failing due to timeouts and the lack of free RAM on my machine to compile v8.
