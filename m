From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grex: init at 1.1.0
Date: Thu, 13 Aug 2020 07:09:34 +0000
Message-ID: <95316.c673303885@nixpkgs.nixlore.dev>
In-Reply-To: <95316@nixpkgs.nixlore.dev>
References: <95316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95316#issuecomment-673303885
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nixpkgs-review rev 2a737ef26bcb683384261a9b8c8ce0065a86ba61
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/cole/.cache/nixpkgs-review/rev-2a737ef26bcb683384261a9b8c8ce0065a86ba61/nixpkgs 28224516e5cfce2782fc8bbc700ca814d4648cb7
Preparing worktree (detached HEAD 28224516e5c)
Updating files: 100% (22432/22432), done.
HEAD is now at 28224516e5c Merge pull request #92964 from lopsided98/initrd-secrets-compressor
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-2a737ef26bcb683384261a9b8c8ce0065a86ba61/nixpkgs -qaP --xml --out-path --show-trace
warning: unknown setting 'experimental-features'
$ git merge --no-commit 2a737ef26bcb683384261a9b8c8ce0065a86ba61
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/cole/.cache/nixpkgs-review/rev-2a737ef26bcb683384261a9b8c8ce0065a86ba61/nixpkgs -qaP --xml --out-path --show-trace --meta
warning: unknown setting 'experimental-features'
1 package added:
grex (init at 1.1.0)

warning: unknown setting 'experimental-features'
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/cole/.cache/nixpkgs-review/rev-2a737ef26bcb683384261a9b8c8ce0065a86ba61/build.nix
warning: unknown setting 'experimental-features'
[4 built, 63 copied (1178.2 MiB), 205.8 MiB DL]
1 package built:
grex

warning: unknown setting 'experimental-features'
$ nix-shell /home/cole/.cache/nixpkgs-review/rev-2a737ef26bcb683384261a9b8c8ce0065a86ba61/shell.nix
warning: unknown setting 'experimental-features'

[nix-shell:~/.cache/nixpkgs-review/rev-2a737ef26bcb683384261a9b8c8ce0065a86ba61]$ 
```
