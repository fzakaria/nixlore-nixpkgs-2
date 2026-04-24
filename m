From: "expenses" <expenses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Fri, 24 Apr 2026 16:32:06 +0000
Message-ID: <197885.c4314738927@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-4314738927
X-GitHub-Login: expenses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to add 1103 to gpuTargets? rocmblas doesn't work on my system despite upstream support: https://github.com/ROCm/rocm-libraries/pull/1320

```
rocBLAS error: Cannot read /nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary.dat: Illegal seek for GPU arch : gfx1103
 List of available TensileLibrary Files :
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1010.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1030.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1100.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1101.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1102.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1150.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1151.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1200.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx1201.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx900.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx906.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx908.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx90a.dat"
"/nix/store/xmmzi8raw2ylfvgm4c1lkbzldysgly5a-rocblas-7.2.2/lib/rocblas/library/TensileLibrary_lazy_gfx942.dat"
```
