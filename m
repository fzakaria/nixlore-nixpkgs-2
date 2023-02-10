From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] arrow-cpp: 9.0.1 -> 11.0.0
Date: Fri, 10 Feb 2023 05:05:42 +0000
Message-ID: <213324.c1425179443@nixpkgs.nixlore.dev>
In-Reply-To: <213324@nixpkgs.nixlore.dev>
References: <213324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213324#issuecomment-1425179443
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
% nix why-depends --derivation nixpkgs#python3Packages.pyvista nixpkgs#arrow-cpp
/nix/store/qnqv1zcbs3vhba4i110l7qpsqxpj9f0m-python3.10-pyvista-0.37.0.drv
└───/nix/store/y258hn1sbvyxd68xvchkiimsiy8hydjs-python3.10-imageio-2.25.0.drv
    └───/nix/store/zx2p0s1ga5911z825s7bv3mr4j5c5r60-python3.10-tifffile-2022.10.10.drv
        └───/nix/store/qydnm6d29sg1zjjn9570yig4jyx0nk3n-python3.10-dask-2023.1.0.drv
            └───/nix/store/pzrwychaqf79l5yf8r1ysdlh00c1fwlh-python3.10-pyarrow-9.0.0.drv
                └───/nix/store/pb4lndv3brkvnb96q1bq98g65h1b2jjz-arrow-cpp-9.0.0.drv
```
