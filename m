From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdvlk-2021.q2.4 - chrono:995:42: internal compiler error: Segmentation fault
Date: Sun, 13 Jun 2021 01:10:17 +0000
Message-ID: <126663.c860133838@nixpkgs.nixlore.dev>
In-Reply-To: <126663@nixpkgs.nixlore.dev>
References: <126663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126663#issuecomment-860133838
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I can't even clone it:

Logs from `nix log /nix/store/sb3llgcsbyg0mwz5ikjx20lfx0iy70nh-amdvlk-src.drv`:

```
Downloading Repo source from https://gerrit.googlesource.com/git-repo
remote: Counting objects: 1   [K
remote: Finding sources:   2% (1/41)   [K
remote: Finding sources:   4% (2/41)   [K
remote: Finding sources:   7% (3/41)   [K
remote: Finding sources:   9% (4/41)   [K
remote: Finding sources:  12% (5/41)   [K
remote: Finding sources:  14% (6/41)   [K
remote: Finding sources:  17% (7/41)   [K
remote: Finding sources:  19% (8/41)   [K
remote: Finding sources:  21% (9/41)   [K
remote: Finding sources:  24% (10/41)   [K
remote: Finding sources:  26% (11/41)   [K
remote: Finding sources:  29% (12/41)   [K
remote: Finding sources:  31% (13/41)   [K
remote: Finding sources:  34% (14/41)   [K
remote: Finding sources:  36% (15/41)   [K
remote: Finding sources:  39% (16/41)   [K
remote: Finding sources:  41% (17/41)   [K
remote: Finding sources:  43% (18/41)   [K
remote: Finding sources:  46% (19/41)   [K
remote: Finding sources:  48% (20/41)   [K
remote: Finding sources:  51% (21/41)   [K
remote: Finding sources:  53% (22/41)   [K
remote: Finding sources:  56% (23/41)   [K
remote: Finding sources:  58% (24/41)   [K
remote: Finding sources:  60% (25/41)   [K
remote: Finding sources:  63% (26/41)   [K
remote: Finding sources:  65% (27/41)   [K
remote: Finding sources:  68% (28/41)   [K
remote: Finding sources:  70% (29/41)   [K
remote: Finding sources:  73% (30/41)   [K
remote: Finding sources:  75% (31/41)   [K
remote: Finding sources:  78% (32/41)   [K
remote: Finding sources:  80% (33/41)   [K
remote: Finding sources:  82% (34/41)   [K
remote: Finding sources:  85% (35/41)   [K
remote: Finding sources:  87% (36/41)   [K
remote: Finding sources:  90% (37/41)   [K
remote: Finding sources:  92% (38/41)   [K
remote: Finding sources:  95% (39/41)   [K
remote: Finding sources:  97% (40/41)   [K
remote: Finding sources: 100% (41/41)   [K
remote: Finding sources: 100% (41/41)[K
remote: Total 41 (delta 19), reused 41 (delta 19)[K
repo: Updating release signing keys to keyset ver 2.3
Downloading manifest from https://github.com/GPUOpen-Drivers/AMDVLK.git
remote: Enumerating objects: 10, done.[K
remote: Counting objects:  10% (1/10)[K
remote: Counting objects:  20% (2/10)[K
remote: Counting objects:  30% (3/10)[K
remote: Counting objects:  40% (4/10)[K
remote: Counting objects:  50% (5/10)[K
remote: Counting objects:  60% (6/10)[K
remote: Counting objects:  70% (7/10)[K
remote: Counting objects:  80% (8/10)[K
remote: Counting objects:  90% (9/10)[K
remote: Counting objects: 100% (10/10)[K
remote: Counting objects: 100% (10/10), done.[K
remote: Compressing objects:  10% (1/10)[K
remote: Compressing objects:  20% (2/10)[K
remote: Compressing objects:  30% (3/10)[K
remote: Compressing objects:  40% (4/10)[K
remote: Compressing objects:  50% (5/10)[K
remote: Compressing objects:  60% (6/10)[K
remote: Compressing objects:  70% (7/10)[K
remote: Compressing objects:  80% (8/10)[K
remote: Compressing objects:  90% (9/10)[K
remote: Compressing objects: 100% (10/10)[K
remote: Compressing objects: 100% (10/10), done.[K
remote: Total 10 (delta 0), reused 4 (delta 0), pack-reused 0[K

repo has been initialized in /nix/store/hzn527k4ch5ypmzhpgz5zaj64fn7s6nk-amdvlk-src
fatal: unable to detect ssh version

```

I using exactly the same snippet as you here (https://github.com/Ashe/dotfiles/blob/e3c83fa118933798f1948299a378f29aa391a6a2/system/configuration.nix#L61 / https://nixos.wiki/wiki/AMD_GPU).

AFAIK amdvlk is not a direct dependency of steam, because I commented amdvlk and steam built and it's working.
