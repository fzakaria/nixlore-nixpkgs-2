From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.cftime: 1.5.1 -> 1.5.1.1
Date: Tue, 02 Nov 2021 18:04:22 +0000
Message-ID: <144234.r795757735@nixpkgs.nixlore.dev>
In-Reply-To: <144234@nixpkgs.nixlore.dev>
References: <144234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144234#pullrequestreview-795757735
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/144234

4 packages marked as broken and skipped:
python38Packages.arviz python38Packages.pymc3 python39Packages.arviz python39Packages.pymc3

4 packages failed to build:
python38Packages.datashader python38Packages.sunpy python39Packages.datashader python39Packages.sunpy

16 packages built:
python38Packages.boltztrap2 python38Packages.cftime python38Packages.h5netcdf python38Packages.meshio python38Packages.netcdf4 python38Packages.pygmt python38Packages.sfepy python38Packages.wrf-python python39Packages.boltztrap2 python39Packages.cftime python39Packages.h5netcdf python39Packages.meshio python39Packages.netcdf4 python39Packages.pygmt python39Packages.sfepy python39Packages.wrf-python
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
