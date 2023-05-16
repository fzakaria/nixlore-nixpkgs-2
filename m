From: "fsagbuya" <fsagbuya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Tue, 16 May 2023 05:05:19 +0000
Message-ID: <231989.c1548995866@nixpkgs.nixlore.dev>
In-Reply-To: <231989@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#issuecomment-1548995866
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> still doesn't build for me
> 
> ```
> nixpkgs-review pr 231989
> $ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/231989/head:refs/nixpkgs-review/1
> $ git worktree add /home/kirillvr/.cache/nixpkgs-review/pr-231989-11/nixpkgs c3dc6acd1147fa4bb2da0147b00183d4a1ca2546
> Preparing worktree (detached HEAD c3dc6acd114)
> Updating files: 100% (35185/35185), done.
> HEAD is now at c3dc6acd114 Merge pull request #232139 from r-ryantm/auto-update/toast
> $ git merge --no-commit --no-ff 9d8f8c11765627f19a238e0915092877f95a4d71
> Auto-merging maintainers/maintainer-list.nix
> Auto-merging pkgs/top-level/python-packages.nix
> Automatic merge went well; stopped before committing as requested
> $ nix build --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/kirillvr/.cache/nixpkgs-review/pr-231989-11/build.nix
> error: hash mismatch in fixed-output derivation '/nix/store/fvxa5gv4vn8682xi1l7kl445bxp9sh6b-gpib_ctypes-0.3.0.tar.gz.drv':
>          specified: sha256-D+UUxla1hvC4xOptIcK3NRdVPJeE2NFAcnYK/8Paka4=
>             got:    sha256-c9l6TNmM4PtbvopnnFi5R1dQ9o3MI39BHHHPSGqfjCY=
> error: 1 dependencies of derivation '/nix/store/xvcwxzia7p6w9rq9hspk2kh3f5v26m7f-python3.10-gpib_ctypes-0.3.0.drv' failed to build
> error: 1 dependencies of derivation '/nix/store/9q9yyq34wak026h88bjd2r0n17vlk23a-python3.11-gpib_ctypes-0.3.0.drv' failed to build
> error: 2 dependencies of derivation '/nix/store/0bi3wmmpdvkqj79cywgqrpiifd20lmqq-review-shell.drv' failed to build
> ```

I'll take a look on this. Will mark as draft for now.
