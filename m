From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Mon, 11 Apr 2022 04:16:23 +0000
Message-ID: <148539.c1094527959@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1094527959
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully ran:

```
nix build -j8 -f . arpack python3.pkgs.{numpy,scipy} openblas suitesparse sundials liblapack fftw{,Float} mpich cholmod-extra cernlib magma
```

Not an exhaustive list, but a good sample of direct dependers.
