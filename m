From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nitime: 0.8.1 -> 0.9
Date: Mon, 04 Jan 2021 17:07:52 +0000
Message-ID: <108407.c754097344@nixpkgs.nixlore.dev>
In-Reply-To: <108407@nixpkgs.nixlore.dev>
References: <108407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108407#issuecomment-754097344
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 108407"                                                           
this path will be fetched (0.04 MiB download, 0.15 MiB unpacked):
  /nix/store/200injw4k6mzr96pszd8fzxn3fj6l10l-nixpkgs-review-2.5.0
copying path '/nix/store/200injw4k6mzr96pszd8fzxn3fj6l10l-nixpkgs-review-2.5.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/108407/head:refs/nixpkgs-review/1
remote: Enumerating objects: 23, done.
remote: Counting objects: 100% (23/23), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 26 (delta 13), reused 15 (delta 13), pack-reused 3
Unpacking objects: 100% (26/26), 231.39 KiB | 606.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   f0e774407c3..bf77245202a  master                -> refs/nixpkgs-review/0
   4553efaedd2..387cef6ee02  refs/pull/108407/head -> refs/nixpkgs-review/1
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-108407/nixpkgs bf77245202a01e542a38ba74a8800b80070eb28f
Preparing worktree (detached HEAD bf77245202a)
HEAD is now at bf77245202a Merge pull request #108219 from prusnak/viennarna
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-108407/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 387cef6ee02d44e0b70a6512b861c57db093cba2
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-108407/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python38Packages.nitime (init at 0.9) python39Packages.nitime (init at 0.9)

1 package updated:
python37Packages.nitime (0.8.1 → 0.9)

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-108407/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/108407

3 packages built:
python37Packages.nitime python38Packages.nitime python39Packages.nitime
```
