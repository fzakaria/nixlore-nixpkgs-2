From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup with NixOS causes an cc linker error
Date: Tue, 09 Apr 2024 04:58:26 +0000
Message-ID: <103642.c2044149022@nixpkgs.nixlore.dev>
In-Reply-To: <103642@nixpkgs.nixlore.dev>
References: <103642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103642#issuecomment-2044149022
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `nix shell nixpkgs#cargo nixpkgs#gcc --command cargo build`

This doesn't work for me for some reason:
```
root@e0aed42f33d7:/workspaces/sshenanigans# nix shell nixpkgs#cargo nixpkgs#gcc --command cargo build
error: path '«unknown»/nix/store/swqzdxbim9vyc8bbzibvia7gq30ih86j-gcc-wrapper-13.2.0-man' is a symlink
```
FWIW I'm running on Ubuntu with Nix installed via the Determinate installer, but I'm not sure if that ought to matter here?
