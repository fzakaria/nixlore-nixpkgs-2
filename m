From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] spark: init 3.5.0, 3.4.0->3.4.2, 3.3.2->3.3.3
Date: Thu, 07 Dec 2023 03:23:37 +0000
Message-ID: <256737.r1769050645@nixpkgs.nixlore.dev>
In-Reply-To: <256737@nixpkgs.nixlore.dev>
References: <256737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256737#pullrequestreview-1769050645
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 256737` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  4 packages failed to build:

- python310Packages.dask-yarn
- python310Packages.dask-yarn.dist
- python311Packages.dask-yarn
- python311Packages.dask-yarn.dist

  11 packages built:

- hadoop (hadoop3 ,hadoop_3_3)
- hadoop2
- hadoop_3_2
- pig
- python310Packages.skein
- python310Packages.skein.dist
- python311Packages.skein
- python311Packages.skein.dist
- spark (spark3 ,spark_3_5)
- spark_3_3
- spark_3_4

`dask-yarn` is also broken on hydra:

* https://hydra.nixos.org/build/241848675
* https://hydra.nixos.org/build/241874750

All the tests seems to run fine on x86_64-linux, and i verified that the correct versions are used. LGTM, thanks!

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
