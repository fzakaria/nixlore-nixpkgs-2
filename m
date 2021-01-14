From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-20.09 got force push?
Date: Thu, 14 Jan 2021 17:30:05 +0000
Message-ID: <109384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109384
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Hi, I just got:
```
git fetch upstream 
remote: Enumerating objects: 1078, done.
remote: Counting objects: 100% (1078/1078), done.
remote: Compressing objects: 100% (27/27), done.
remote: Total 1547 (delta 1054), reused 1069 (delta 1051), pack-reused 469
Receiving objects: 100% (1547/1547), 1.08 MiB | 3.01 MiB/s, done.
Resolving deltas: 100% (1189/1189), completed with 327 local objects.
From github.com:NixOS/nixpkgs
   8eb0bdc1469..bede7ee08c6  haskell-updates      -> upstream/haskell-updates
   c8d8d172933..80badc893dc  master               -> upstream/master
 + aa5b9cd16b9...808b5dd5cbb nixos-20.09          -> upstream/nixos-20.09  (forced update)
   d7d6f82e869..6d06166fb72  nixos-20.09-small    -> upstream/nixos-20.09-small
   5ff4a674125..79150e05734  nixos-unstable-small -> upstream/nixos-unstable-small
   875bcac79d4..0768790e7cd  nixpkgs-20.09-darwin -> upstream/nixpkgs-20.09-darwin
   875bcac79d4..3d8fa5f7215  release-20.09        -> upstream/release-20.09
   e85084a85bd..44f5b1d3bd2  staging              -> upstream/staging
   8f2460d407f..7172fda5c71  staging-20.09        -> upstream/staging-20.09
   318e673af06..730ff71234d  staging-next         -> upstream/staging-next
```
Why is nixos-20.09 not protected from force pushes and why was there a force push?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109384
