From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.54.0 -> 1.57.0
Date: Thu, 10 Jun 2021 09:58:23 +0000
Message-ID: <126425.c858486340@nixpkgs.nixlore.dev>
In-Reply-To: <126425@nixpkgs.nixlore.dev>
References: <126425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126425#issuecomment-858486340
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

worked here
```
$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/teto/.cache/nixpkgs-review/pr-126425-1/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/126425

6 packages marked as broken and skipped:
atom-beta electron_3 electron_4 electron_5 obinskit termius

43 packages built:
atom authy azuredatastudio bitwarden blockbench-electron electron electron_10 electron_11 electron_12 electron_6 electron_7 electron_8 electron_9 element-desktop etcher freetube hakuneko hyper-haskell jitsi-meet-electron kodestudio logseq marp nix-tour obsidian openbazaar-client sidequest simplenote stretchly super-productivity teams teleprompter todoist-electron trilium-desktop typora uivonim vieb vscode vscode-fhs vscode-with-extensions vscodium vscodium-fhs whirlpool-gui wire-desktop
```
