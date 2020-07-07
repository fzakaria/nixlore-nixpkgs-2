From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatmp3: init at 3.8
Date: Tue, 07 Jul 2020 15:51:42 +0000
Message-ID: <92296.r444026400@nixpkgs.nixlore.dev>
In-Reply-To: <92296@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296#pullrequestreview-444026400
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

```
✔ ~/src/github.com/nixos/nixpkgs [master|✔] 
11:50 $ nixpkgs-review pr 92296
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/92296/head:refs/nixpkgs-review/1
remote: Enumerating objects: 6, done.
remote: Counting objects: 100% (6/6), done.
remote: Total 9 (delta 6), reused 6 (delta 6), pack-reused 3
Unpacking objects: 100% (9/9), 1.21 KiB | 51.00 KiB/s, done.
From ssh://github.com/NixOS/nixpkgs
   a54cd1cace0..56619d6ebb7  master               -> refs/nixpkgs-review/0
 + bdd65f3f69d...6329518af37 refs/pull/92296/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/matt/.cache/nixpkgs-review/pr-92296/nixpkgs 56619d6ebb7bef4f379fd909d6909d93b3121131
Preparing worktree (detached HEAD 56619d6ebb7)
HEAD is now at 56619d6ebb7 Merge pull request #85992 from symphorien/ibus-db
$ git merge --no-commit 6329518af37151d6ba3a6726ac8b25262e513f9c
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/matt/.cache/nixpkgs-review/pr-92296/build.nix
[3 built, 115 copied (359.8 MiB), 80.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/92296
1 package built:
whatmp3

$ nix-shell /home/matt/.cache/nixpkgs-review/pr-92296/shell.nix
these paths will be fetched (1.51 MiB download, 8.27 MiB unpacked):
  /nix/store/a4zs0slb4fmmr3js1ik2ckl282515k62-bash-interactive-4.4-p23-doc
  /nix/store/csdsyicqjal4viixw4ispx2hi17r0pz5-readline-7.0p5
  /nix/store/fdc7zi9sk8jlmw0rshcb585xawxb2r5m-bash-interactive-4.4-p23-dev
  /nix/store/k0bldh4a1blg50psfjfkmmsap6zkx9d1-bash-interactive-4.4-p23-man
  /nix/store/x4gd806afbgx0ag1jf8y7blzrrhiyx8q-bash-interactive-4.4-p23
  /nix/store/x718i4nnyhz46hrgmhb3xq6sijaq845x-bash-interactive-4.4-p23-info
copying path '/nix/store/a4zs0slb4fmmr3js1ik2ckl282515k62-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/x718i4nnyhz46hrgmhb3xq6sijaq845x-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/k0bldh4a1blg50psfjfkmmsap6zkx9d1-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/csdsyicqjal4viixw4ispx2hi17r0pz5-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/x4gd806afbgx0ag1jf8y7blzrrhiyx8q-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/fdc7zi9sk8jlmw0rshcb585xawxb2r5m-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...

[nix-shell:~/.cache/nixpkgs-review/pr-92296]$ ./results/whatmp3/bin/whatmp3 --version
.whatmp3-wrapped 3.8
```

Reviewed-by: mdlayher <mdlayher@users.noreply.github.com>
