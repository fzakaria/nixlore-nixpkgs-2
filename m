From: "kamadorueda" <kamadorueda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.aioextensions: init at 20.11.1517005
Date: Wed, 18 Nov 2020 13:29:04 +0000
Message-ID: <103819.c729677518@nixpkgs.nixlore.dev>
In-Reply-To: <103819@nixpkgs.nixlore.dev>
References: <103819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103819#issuecomment-729677518
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nixpkgs$ nix-review rev HEAD
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0
$ git worktree add /home/kamado/.cache/nixpkgs-review/rev-430422ae9e5583bae60f7b78abec0f9458fe5232/nixpkgs 7e25b7113271cf80eb0f950da2e1aa7b382eb268
Preparing worktree (detached HEAD 7e25b711327)
Updating files: 100% (23228/23228), done.
HEAD is now at 7e25b711327 nixos: use nativeBuildInputs in make- iso9660-image and system-tarball
$ nix-env -f /home/kamado/.cache/nixpkgs-review/rev-430422ae9e5583bae60f7b78abec0f9458fe5232/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 430422ae9e5583bae60f7b78abec0f9458fe5232
Updating 7e25b711327..430422ae9e5
Fast-forward
 .../python-modules/aioextensions/default.nix   | 35 +++++++++++++++++++
 pkgs/top-level/python-packages.nix             |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/aioextensions/default.nix
$ nix-env -f /home/kamado/.cache/nixpkgs-review/rev-430422ae9e5583bae60f7b78abec0f9458fe5232/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python37Packages.aioextensions (init at 20.11.1517005) python38Packages.aioextensions (init at 20.11.1517005)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/kamado/.cache/nixpkgs-review/rev-430422ae9e5583bae60f7b78abec0f9458fe5232/build.nix
[2 built, 0.0 MiB DL]
2 packages built:
python37Packages.aioextensions python38Packages.aioextensions

$ nix-shell /home/kamado/.cache/nixpkgs-review/rev-430422ae9e5583bae60f7b78abec0f9458fe5232/shell.nix

[nix-shell:~/.cache/nixpkgs-review/rev-430422ae9e5583bae60f7b78abec0f9458fe5232]$
```
