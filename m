From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.84.0 -> 0.84.1
Date: Fri, 25 Jun 2021 14:31:12 +0000
Message-ID: <128095.r692882708@nixpkgs.nixlore.dev>
In-Reply-To: <128095@nixpkgs.nixlore.dev>
References: <128095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128095#pullrequestreview-692882708
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
10:26 $ nixpkgs-review pr 128095
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/128095/head:refs/nixpkgs-review/1
remote: Enumerating objects: 7, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 7 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (7/7), 584 bytes | 292.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   712830d101d..d4826151d44  master                -> refs/nixpkgs-review/0
   9139eb5aeeb..c20a1809374  refs/pull/128095/head -> refs/nixpkgs-review/1
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-128095/nixpkgs d4826151d4461aecf5eeda12cea75e77df7f72e9
Preparing worktree (detached HEAD d4826151d44)
Updating files: 100% (26739/26739), done.
HEAD is now at d4826151d44 Merge pull request #127998 from ehmry/plan9port
$ git merge --no-commit c20a18093742134137b583fe66cec77823e30420
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-128095/build.nix
[4 built, 2 copied (2.1 MiB), 0.7 MiB DL]
https://github.com/NixOS/nixpkgs/pull/128095
1 package built:
hugo

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-128095/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/0b90d74742wl9vpy0vpd89k6cks9xvd9-bash-interactive-4.4-p23-man
  /nix/store/lp6ccpip5ygq0k813gyb9m4iashzk2r0-bash-interactive-4.4-p23-doc
  /nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev
  /nix/store/w36p4hgm1wzg13ms9dl01drs1qb2a2s9-bash-interactive-4.4-p23-info
copying path '/nix/store/lp6ccpip5ygq0k813gyb9m4iashzk2r0-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/lp90qhw19dcp79cnlicjg09llgh7dzsz-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/w36p4hgm1wzg13ms9dl01drs1qb2a2s9-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/0b90d74742wl9vpy0vpd89k6cks9xvd9-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-128095]$ ./results/hugo/bin/hugo version
hugo v0.84.1+extended linux/amd64 BuildDate=unknown

```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
