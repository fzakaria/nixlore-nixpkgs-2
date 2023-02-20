From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tbb: should we enable HWLOC (Hardware Locality)?
Date: Mon, 20 Feb 2023 01:16:39 +0000
Message-ID: <217262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217262
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

>If you need NUMA/Hybrid CPU support in oneTBB, you need to make sure that HWLOC* is installed on your system.

I don't understand what that is.

https://github.com/oneapi-src/oneTBB/pull/1028/files

>The oneAPI Threading Building Blocks (oneTBB) implementation requires [the hwloc library](https://www-lb.open-mpi.org/projects/hwloc) to query NUMA(version >= 1.11) and Hybrid CPUs(version >= 2.4) topology information.

https://oneapi-src.github.io/oneTBB/main/reference/info_namespace.html

We have [hwloc](https://search.nixos.org/packages?channel=unstable&show=hwloc&from=0&size=50&sort=relevance&type=packages&query=HWLOC) packaged and could enable it, e.g. in https://github.com/NixOS/nixpkgs/pull/216991 to prevent another mass rebuild.

What do you think?

cc maintainer @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217262
