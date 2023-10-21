From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Sat, 21 Oct 2023 15:45:12 +0000
Message-ID: <257225.c1773835376@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#issuecomment-1773835376
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh-session
$ nixpkgs-review pr 257225                                       
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/257225/head:refs/nixpkgs-review/1
remote: Enumerating objects: 19620, done.
remote: Counting objects: 100% (8052/8052), done.
remote: Compressing objects: 100% (473/473), done.
remote: Total 19620 (delta 7752), reused 7739 (delta 7539), pack-reused 11568
Receiving objects: 100% (19620/19620), 14.13 MiB | 4.17 MiB/s, done.
Resolving deltas: 100% (13783/13783), completed with 1986 local objects.
From https://github.com/NixOS/nixpkgs
   794f34657e06..4c56e390e88a  master                -> refs/nixpkgs-review/0
   4653526efb76..95645f522d38  refs/pull/257225/head -> refs/nixpkgs-review/1
$ git worktree add /home/toastal/.cache/nixpkgs-review/pr-257225/nixpkgs 4c56e390e88a88c2aaddbb6230fffd04e9968d8b
Preparing worktree (detached HEAD 4c56e390e88a)
Updating files: 100% (37689/37689), done.
HEAD is now at 4c56e390e88a Merge pull request #257894 from chewblacka/update-codebraid
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-257225/nixpkgs nixpkgs-overlays=/tmp/tmpq_2g2bge -qaP --xml --out-path --show-trace --no-allow-import-from-derivation
$ git merge --no-commit --no-ff 95645f522d389f1c6db6026c20ea6f3e901c1aba
Automatic merge went well; stopped before committing as requested
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-257225/nixpkgs nixpkgs-overlays=/tmp/tmpq_2g2bge -qaP --xml --out-path --show-trace --no-allow-import-from-derivation --meta
1 package updated:
ejabberd (23.01 → 23.10)

$ nix build --nix-path nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-257225/nixpkgs nixpkgs-overlays=/tmp/tmpq_2g2bge --extra-experimental-features nix-command no-url-literals --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed -f /home/toastal/.cache/nixpkgs-review/pr-257225/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/257225

1 package built:
ejabberd

$ /nix/store/dmjl9wb96rq5xgyl90apijivgyg3p3mw-nix-2.17.1/bin/nix-shell /home/toastal/.cache/nixpkgs-review/pr-257225/shell.nix --nix-path nixpkgs=/home/toastal/.cache/nixpkgs-review/pr-257225/nixpkgs nixpkgs-overlays=/tmp/tmpq_2g2bge
```
