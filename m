From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gdcm: 3.0.8 -> 3.0.9
Date: Wed, 12 May 2021 16:59:49 +0000
Message-ID: <122654.c839942080@nixpkgs.nixlore.dev>
In-Reply-To: <122654@nixpkgs.nixlore.dev>
References: <122654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122654#issuecomment-839942080
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-shell -p nixpkgs-review --run "nixpkgs-review pr 122654"                                           
this path will be fetched (0.03 MiB download, 0.12 MiB unpacked):
  /nix/store/yxw8rgq3rfmdkmy73fli28v45nz03dw1-nixpkgs-review-2.6.0
copying path '/nix/store/yxw8rgq3rfmdkmy73fli28v45nz03dw1-nixpkgs-review-2.6.0' from 'https://cache.nixos.org'...
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/122654/head:refs/nixpkgs-review/1
remote: Enumerating objects: 975, done.
remote: Counting objects: 100% (687/687), done.
remote: Compressing objects: 100% (138/138), done.
remote: Total 975 (delta 607), reused 585 (delta 544), pack-reused 288
Receiving objects: 100% (975/975), 1.10 MiB | 1.61 MiB/s, done.
Resolving deltas: 100% (658/658), completed with 202 local objects.
From https://github.com/NixOS/nixpkgs
   00794f2270c..dfe21513517  master                -> refs/nixpkgs-review/0
 + 64eb48407b6...47ea4a9b654 refs/pull/122654/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/thiago/.cache/nixpkgs-review/pr-122654/nixpkgs dfe21513517ddc7d0ee724c6231d7e7f7cbdbe91
Preparing worktree (detached HEAD dfe21513517)
Updating files: 100% (25853/25853), done.
HEAD is now at dfe21513517 Merge pull request #122648 from primeos/chromiumDev
$ nix-env --option system x86_64-linux -f /home/thiago/.cache/nixpkgs-review/pr-122654/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 47ea4a9b65478604087a1f06e258a8f9cccbbed0
Auto-merging pkgs/top-level/all-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/thiago/.cache/nixpkgs-review/pr-122654/nixpkgs -qaP --xml --out-path --show-trace --meta
6 packages updated:
gdcm (3.0.8 → 3.0.9) python38Packages.gdcm (3.0.8 → 3.0.9) python39Packages.gdcm (3.0.8 → 3.0.9) octave python3.8-dicom2nifti python3.9-dicom2nifti

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/thiago/.cache/nixpkgs-review/pr-122654/build.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/122654

6 packages built:
gdcm octavePackages.dicom python38Packages.dicom2nifti python38Packages.gdcm python39Packages.dicom2nifti python39Packages.gdcm
```
