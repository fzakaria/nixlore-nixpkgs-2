From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf fails to build for aarch64
Date: Tue, 17 Aug 2021 17:25:44 +0000
Message-ID: <115788.c900491175@nixpkgs.nixlore.dev>
In-Reply-To: <115788@nixpkgs.nixlore.dev>
References: <115788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115788#issuecomment-900491175
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rmcgibbo This issue is back!

https://hydra.nixos.org/build/148941124 -> https://hydra.nixos.org/build/148748621

```
NetCDF: HDF error
Location: file ncdump.c; line 1732
FAIL tst_nccopy4.sh (exit status: 1)
```

---

Also makes `pdal` and `cloudcompare` fail to build as a result: https://github.com/NixOS/nixpkgs/pull/134436#issuecomment-900494279
