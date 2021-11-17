From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: use buildFeatures and checkFeatures for rust packages
Date: Wed, 17 Nov 2021 02:00:42 +0000
Message-ID: <146243.c971086690@nixpkgs.nixlore.dev>
In-Reply-To: <146243@nixpkgs.nixlore.dev>
References: <146243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146243#issuecomment-971086690
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review on darwin (skipping openethereum), no new breakages:
https://github.com/figsoda/nixpkgs-test/runs/4230339511
```
4 packages marked as broken and skipped:
eww eww-wayland oni2 xidlehook

5 packages failed to build:
diesel-cli librespot menyoki wasmer zenith-nvidia

$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/146243/head:refs/nixpkgs-review/1
$ git worktree add /Users/runner/.cache/nixpkgs-review/pr-146243/nixpkgs 75b645529450fd4bac3b897dc1fab1701ade3465
$ git merge --no-commit --no-ff 0e9320dc5f2cf9914711ff44f1251a4c7bd0d30b
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/runner/.cache/nixpkgs-review/pr-146243/build.nix

Link to currently reviewing PR:
]8;;https://github.com/NixOS/nixpkgs/pull/146243\https://github.com/NixOS/nixpkgs/pull/146243]8;;\

47 packages built:
alfis alfis-nogui bat-extras.batgrep bore cargo-audit cargo-deny cargo-embed code-server elan elixir_ls finalfusion-utils haskellPackages.neuron lucky-commit neuron-notes nushell openvscode-server ouch pijul plausible regenkfs ripgrep ripgrep-all routinator rust-analyzer rust-analyzer-unwrapped rustup sccache selene sheesy-cli spacevim spotifyd statix stylua termplay tiny todiff tokei vaultwarden vaultwarden-mysql vaultwarden-postgresql vector vimPlugins.statix vscode-extensions.matklad.rust-analyzer vscode-extensions.vadimcn.vscode-lldb websocat xxv zenith
```
