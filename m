From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnudatalanguage: Init at 1.0.0
Date: Sun, 03 Oct 2021 18:57:30 +0000
Message-ID: <107056.c933006442@nixpkgs.nixlore.dev>
In-Reply-To: <107056@nixpkgs.nixlore.dev>
References: <107056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107056#issuecomment-933006442
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnudatalanguage` build error on `x86_64-linux`:
```console
$ nix-run-local nixUnstable build .#gnudatalanguage
error: builder for '/nix/store/8cs5zkvnxjsjxsn9vxp5g5nfkd6jqfqz-netcdf-4.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > checking size of void*... 8
       > checking for library containing deflate... -lz
       > checking for library containing dlopen... -ldl
       > checking for floor in -lm... yes
       > checking for library containing H5Fflush... -lhdf5
       > checking for library containing H5DSis_scale... -lhdf5_hl
       > checking hdf5.h usability... yes
       > checking hdf5.h presence... yes
       > checking for hdf5.h... yes
       > configure: error: HDF5 was not built with zlib, which is required. Rebuild HDF5 with zlib.
       For full logs, run 'nix log /nix/store/8cs5zkvnxjsjxsn9vxp5g5nfkd6jqfqz-netcdf-4.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/83klg4i9yf299xr62hnn18wpx2dkahf5-gnudatalanguage-1.0.0.drv' failed to build
```
