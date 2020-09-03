From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: 2020.03 -> 2020.07
Date: Thu, 03 Sep 2020 21:30:22 +0000
Message-ID: <94579.c686774597@nixpkgs.nixlore.dev>
In-Reply-To: <94579@nixpkgs.nixlore.dev>
References: <94579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94579#issuecomment-686774597
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 94579"                                                                                        
these paths will be fetched (0.08 MiB download, 0.40 MiB unpacked):
  /nix/store/f2psh8ldz2a1svicp2a1l20x38ik1qj2-nixpkgs-review-2.3.1
  /nix/store/y8fkm1p4s3al9p29kxargz30h1hkjlwj-bash-interactive-4.4-p23-dev
copying path '/nix/store/y8fkm1p4s3al9p29kxargz30h1hkjlwj-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/f2psh8ldz2a1svicp2a1l20x38ik1qj2-nixpkgs-review-2.3.1' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/94579/head:refs/nixpkgs-review/1
remote: Enumerating objects: 1435, done.
remote: Counting objects: 100% (1435/1435), done.
remote: Compressing objects: 100% (9/9), done.
remote: Total 2581 (delta 1428), reused 1426 (delta 1426), pack-reused 1146
Receiving objects: 100% (2581/2581), 1.22 MiB | 1.47 MiB/s, done.
Resolving deltas: 100% (1879/1879), completed with 726 local objects.
From https://github.com/NixOS/nixpkgs
   f2e3b797500..8272eff97ae  master               -> refs/nixpkgs-review/0
 + 9a94a78c778...8f8f6f2a464 refs/pull/94579/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-94579-4/nixpkgs 8272eff97ae2a874800ba7bbe730e0924cbaca1c
Preparing worktree (detached HEAD 8272eff97ae)
HEAD is now at 8272eff97ae Merge pull request #96269 from deviant/remove-quilt-series
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-94579-4/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit 8f8f6f2a4641cdcc710887aaf66928ae70b8396c
Automatic merge went well; stopped before committing as requested
$ nix-env -f /home/thiago/.cache/nixpkgs-review/pr-94579-4/nixpkgs -qaP --xml --out-path --show-trace --meta
1 package updated:
meshlab (2020.03 → 2020.07)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-94579-4/build.nix
[2 built, 278 copied (1293.0 MiB), 293.2 MiB DL]
https://github.com/NixOS/nixpkgs/pull/94579
1 package built:
meshlab

$ nix-shell /home/thiago/.cache/nixpkgs-review/pr-94579-4/shell.nix
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/469ka5i7apwb6bndlmvvjvdqp7pwxvrs-bash-interactive-4.4-p23-dev
  /nix/store/730pf29v2hvr5r3sh5xqrg5md8xn8ixr-bash-interactive-4.4-p23-info
  /nix/store/lg9km6zld8k4lv43sj1hczk430q4x6j7-bash-interactive-4.4-p23-doc
  /nix/store/x6krp9hzsqgfwdic4i5ywxziwadsghlf-bash-interactive-4.4-p23-man
copying path '/nix/store/lg9km6zld8k4lv43sj1hczk430q4x6j7-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/730pf29v2hvr5r3sh5xqrg5md8xn8ixr-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/x6krp9hzsqgfwdic4i5ywxziwadsghlf-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/469ka5i7apwb6bndlmvvjvdqp7pwxvrs-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

```
