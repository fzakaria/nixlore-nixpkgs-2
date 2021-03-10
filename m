From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netcdf fails to build for aarch64
Date: Wed, 10 Mar 2021 19:30:04 +0000
Message-ID: <115788.c795959083@nixpkgs.nixlore.dev>
In-Reply-To: <115788@nixpkgs.nixlore.dev>
References: <115788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115788#issuecomment-795959083
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> downgrading HDF5 to 1.10.6 also solves this issue

https://github.com/Unidata/netcdf-c/issues/1857#issuecomment-768520125

The first failure was https://hydra.nixos.org/build/137684866, when we bumped hdf5 1.10.6 -> 1.10.7.
