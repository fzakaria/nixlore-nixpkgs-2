From: "bittner" <bittner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: bash-it
Date: Thu, 24 Jul 2025 16:31:31 +0000
Message-ID: <243587.c3114113282@nixpkgs.nixlore.dev>
In-Reply-To: <243587@nixpkgs.nixlore.dev>
References: <243587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243587#issuecomment-3114113282
X-GitHub-Login: bittner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When this is implemented, I would suggest to also add [programs.bash.**bashIt**](https://mynixos.com/nixpkgs/options/programs.bash) and try to align that with [programs.zsh.**ohMyZsh**](https://mynixos.com/nixpkgs/options/programs.zsh) as much as it makes sense.

- Likely place for the `bash-it` package: [`/pkgs/by-name/ba/bash-it`](https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/ba)
- Likely place for the `programs.bash.bashIt` option: [`/nixos/modules/programs/bash/bash-it.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/bash/bash.nix)
