From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: 4.4.1 -> 4.5.0
Date: Sun, 03 Jan 2021 12:26:45 +0000
Message-ID: <108307.r560692272@nixpkgs.nixlore.dev>
In-Reply-To: <108307@nixpkgs.nixlore.dev>
References: <108307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108307#pullrequestreview-560692272
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

```
$ nixpkgs-review pr 108307
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/108307/head:refs/nixpkgs-review/1
remote: Enumerating objects: 5, done.
remote: Counting objects: 100% (5/5), done.
remote: Total 7 (delta 5), reused 5 (delta 5), pack-reused 2
Unpacking objects: 100% (7/7), 660 bytes | 330.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   2497a55f5f0..4d0e996b71d  master                -> refs/nixpkgs-review/0
   168f36153b1..9d0164d53d4  refs/pull/108307/head -> refs/nixpkgs-review/1
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-108307/nixpkgs 4d0e996b71d48ac0155ffc0a4de38a4c4743debd
Preparing worktree (detached HEAD 4d0e996b71d)
HEAD is now at 4d0e996b71d Merge pull request #108303 from siraben/codec2-darwin
$ git merge --no-commit 9d0164d53d42417e19f9cea858801fef2cf01768
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-108307/build.nix
[3 built, 266 copied (1103.2 MiB), 245.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/108307
1 package built:
pdfpc

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-108307/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/8fmzmylr9l60yir9qzixyksrfdshnan6-bash-interactive-4.4-p23-doc
  /nix/store/i539vammbyynzv6rh55aq5l79k79awcx-bash-interactive-4.4-p23-dev
  /nix/store/j9bq7mdvqrncsk9bprbc47gcwr422k94-bash-interactive-4.4-p23-man
  /nix/store/qd5vfykrf9cag5swl66rg5b10jlpzmwb-bash-interactive-4.4-p23-info
copying path '/nix/store/8fmzmylr9l60yir9qzixyksrfdshnan6-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/i539vammbyynzv6rh55aq5l79k79awcx-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/qd5vfykrf9cag5swl66rg5b10jlpzmwb-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/j9bq7mdvqrncsk9bprbc47gcwr422k94-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...

```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
