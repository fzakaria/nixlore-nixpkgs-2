From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.immutables: 0.19 -> 0.20
Date: Sat, 19 Aug 2023 00:35:55 +0000
Message-ID: <249624.c1684605307@nixpkgs.nixlore.dev>
In-Reply-To: <249624@nixpkgs.nixlore.dev>
References: <249624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249624#issuecomment-1684605307
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249624 -p python310Packages.awkward -p python310Packages.coffea -p python310Packages.dask-awkward -p python310Packages.mplhep -p python310Packages.uproot -p python310Packages.vector` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.coffea
- python310Packages.coffea.dist (python310Packages.coffea.dist.dist)

  10 packages built:

- python310Packages.awkward
- python310Packages.awkward.dist (python310Packages.awkward.dist.dist)
- python310Packages.dask-awkward
- python310Packages.dask-awkward.dist (python310Packages.dask-awkward.dist.dist)
- python310Packages.mplhep
- python310Packages.mplhep.dist (python310Packages.mplhep.dist.dist)
- python310Packages.uproot
- python310Packages.uproot.dist (python310Packages.uproot.dist.dist)
- python310Packages.vector
- python310Packages.vector.dist (python310Packages.vector.dist.dist)
```
error: builder for '/nix/store/5wdldj241q8nwd1j6g1mj5764k7s437r-python3.10-coffea-2023.6.0.rc1.drv' failed with exit code 1;
       last 10 log lines:
       > Requirement already satisfied: hist>=2 in /nix/store/dlj4blh5bi7gwz57wr0gfdrh04pi3jg2-python3.10-hist-2.7.1/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (2.7.1)
       > Requirement already satisfied: correctionlib>=2.0.0 in /nix/store/53j9cp13a859lhq9rhlivsyfmfxmnbix-python3.10-correctionlib-2.2.2/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (2.2.2)
       > Requirement already satisfied: matplotlib>=3 in /nix/store/1g11dxqwcamjs2panan0hi64qq5vy0if-python3.10-matplotlib-3.7.2/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (3.7.2)
       > Requirement already satisfied: dask-awkward>=2023.6.3 in /nix/store/w1mdbi399r9hrv169ifhmwddiixmn3id-python3.10-dask-awkward-2023.8.1/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (2023.8.1)
       > Requirement already satisfied: lz4 in /nix/store/k548kffp35mpm713nhjp0pf9ybvnrhgx-python3.10-python-lz4-4.3.2/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (4.3.2)
       > Requirement already satisfied: dask-histogram>=2023.6.0 in /nix/store/lq63f87x3krp753wlw1qk9501jzb4swb-python3.10-dask-histogram-2023.6.0/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (2023.6.0)
       > Requirement already satisfied: cloudpickle>=1.2.3 in /nix/store/qxfncj7s0661fqiywbvbrqv0bk6yafc6-python3.10-cloudpickle-2.2.1/lib/python3.10/site-packages (from coffea==2023.6.0rc1) (2.2.1)
       > ERROR: Could not find a version that satisfies the requirement numpy<1.25,>=1.22.0 (from coffea) (from versions: none)
```
