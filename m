From: "64z3r" <64z3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGSEGV when trying to open unstable VSCode/VSCodium in conda-shell environment
Date: Tue, 01 Nov 2022 22:22:16 +0000
Message-ID: <198829.c1299303823@nixpkgs.nixlore.dev>
In-Reply-To: <198829@nixpkgs.nixlore.dev>
References: <198829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198829#issuecomment-1299303823
X-GitHub-Login: 64z3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.nixos.org/t/glibc-error-in-fhs-nix-shell-with-stable-unstable-packages/14687

Can confirm that it's related to the issue.

With
```fish
env LD_LIBRARY_PATH= code .
```
VSCode starts from within the conda-shell environment (fhs), but this way it's pretty useless for me... VSCode is unaware of any Conda/Python envs.

Guess I will have to stay on stable until this problem gets resolved and luckily later stable versions of VSCode/VSCodium shouldn't be affected by this.

Thank you for looking into this!
