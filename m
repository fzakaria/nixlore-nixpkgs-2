From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioextensions: init at 20.11.1517005
Date: Sat, 14 Nov 2020 16:43:06 +0000
Message-ID: <103819.c727233045@nixpkgs.nixlore.dev>
In-Reply-To: <103819@nixpkgs.nixlore.dev>
References: <103819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103819#issuecomment-727233045
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
# Linux kamado 5.4.0-53-generic #59-Ubuntu SMP Wed Oct 21 09:38:44 UTC 2020 x86_64 x86_64 x86_64 GNU/Linux
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/kamado/.cache/nixpkgs-review/rev-458a7ced196c73854d1fe9a8b3766275d70537e1/nixpkgs ee9dabbdcc465cd28a7c282bda240aaaa224dc08
Preparing worktree (detached HEAD ee9dabbdcc4)
Updating files: 100% (23192/23192), done.
HEAD is now at ee9dabbdcc4 Merge pull request #103806 from r-ryantm/auto-update/python3.7-sphinxcontrib-katex
$ nix-env -f /home/kamado/.cache/nixpkgs-review/rev-458a7ced196c73854d1fe9a8b3766275d70537e1/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 458a7ced196c73854d1fe9a8b3766275d70537e1
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/kamado/.cache/nixpkgs-review/rev-458a7ced196c73854d1fe9a8b3766275d70537e1/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python37Packages.aioextensions (init at 20.9.2315218) python38Packages.aioextensions (init at 20.9.2315218)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/kamado/.cache/nixpkgs-review/rev-458a7ced196c73854d1fe9a8b3766275d70537e1/build.nix
[3 built, 0.0 MiB DL]
2 packages built:
python37Packages.aioextensions python38Packages.aioextensions

$ nix-shell /home/kamado/.cache/nixpkgs-review/rev-458a7ced196c73854d1fe9a8b3766275d70537e1/shell.nix
```
