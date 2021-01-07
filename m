From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-boxes: remove xen as dependency
Date: Thu, 07 Jan 2021 20:38:56 +0000
Message-ID: <108716.c756370236@nixpkgs.nixlore.dev>
In-Reply-To: <108716@nixpkgs.nixlore.dev>
References: <108716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108716#issuecomment-756370236
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```shell
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 108716"                                                      
this path will be fetched (0.04 MiB download, 0.15 MiB unpacked):
  /nix/store/djjcy5s3073x2p1jnnn8gmdpbabw1gx8-nixpkgs-review-2.5.0
copying path '/nix/store/djjcy5s3073x2p1jnnn8gmdpbabw1gx8-nixpkgs-review-2.5.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/108716/head:refs/nixpkgs-review/1
remote: Enumerating objects: 55, done.
remote: Counting objects: 100% (55/55), done.
remote: Compressing objects: 100% (23/23), done.
remote: Total 66 (delta 43), reused 32 (delta 32), pack-reused 11
Unpacking objects: 100% (66/66), 90.55 KiB | 337.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   d9dba88d08a..e0f22de78a6  master                -> refs/nixpkgs-review/0
 + d2a0638087a...4cd39c9c149 refs/pull/108716/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-108716/nixpkgs e0f22de78a6c0a5ec3582211b05fb2b6512d4e77
Preparing worktree (detached HEAD e0f22de78a6)
HEAD is now at e0f22de78a6 Merge pull request #107894 from JamieMagee/advantage_air
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-108716/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 4cd39c9c149fafb392ea923449226473c054128b
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-108716/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
gnome-boxes

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-108716/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/108716

1 package built:
gnome3.gnome-boxes
```
