From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdf5: fix static build
Date: Tue, 01 Aug 2023 14:01:41 +0000
Message-ID: <244630.r1557087304@nixpkgs.nixlore.dev>
In-Reply-To: <244630@nixpkgs.nixlore.dev>
References: <244630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244630#pullrequestreview-1557087304
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure that solves the problem. If try to do a cross compile, I get:
`nix-build -A pkgsCross.aarch64-multiplatform.hdf5`

```
  CC       H5Zshuffle.lo
  CC       H5Zscaleoffset.lo
  CC       H5Zszip.lo
  CC       H5Ztrans.lo
  CCLD     H5detect
  CCLD     H5make_libsettings
  GEN      H5Tinit.c
/nix/store/a7f7xfp9wyghf44yv6l6fv9dfw492hd3-bash-5.2-p15/bin/bash: line 3: ./H5detect: cannot execute binary file: Exec format error
```
