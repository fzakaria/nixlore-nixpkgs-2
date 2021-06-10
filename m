From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.54.0 -> 1.57.0
Date: Thu, 10 Jun 2021 02:14:43 +0000
Message-ID: <126425.c858226566@nixpkgs.nixlore.dev>
In-Reply-To: <126425@nixpkgs.nixlore.dev>
References: <126425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126425#issuecomment-858226566
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126425` at 59b42203 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- electron_3
- electron_4
- electron_5

  17 packages built successfully:

- electron (electron_13)
- electron_10
- electron_11
- electron_12
- electron_6
- electron_7
- electron_8
- electron_9
- element-desktop
- nix-tour
- stretchly
- teleprompter
- uivonim
- vieb
- vscode
- vscode-with-extensions
- vscodium

--------

Result of `nixpkgs-review pr 126425` at 59b42203 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- electron_3
- electron_4
- electron_5
- obinskit

  1 package failed to build:

- termius <https://gist.github.com/b668b939a30b5221032348711438e912>

  1 package skipped due to time constraints:

- hyper-haskell

  43 packages built successfully:

- atom
- atom-beta
- authy
- azuredatastudio
- bitwarden
- blockbench-electron
- electron (electron_13)
- electron_10
- electron_11
- electron_12
- electron_6
- electron_7
- electron_8
- electron_9
- element-desktop
- etcher
- freetube
- hakuneko
- jitsi-meet-electron
- kodestudio
- logseq
- marp
- nix-tour
- obsidian
- openbazaar-client
- sidequest
- simplenote
- stretchly
- super-productivity
- teams
- teleprompter
- todoist-electron
- trilium-desktop
- typora
- uivonim
- vieb
- vscode
- vscode-fhs
- vscode-with-extensions
- vscodium
- vscodium-fhs
- whirlpool-gui
- wire-desktop

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/applications/editors/atom/default.nix:22:12:
```
   |
22 |     inherit name;
   |            ^
```
Near pkgs/applications/editors/atom/default.nix:23:5:
```
   |
23 |     version = fullVersion;
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
