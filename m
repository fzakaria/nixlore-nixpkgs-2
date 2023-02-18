From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: Add and propagate metis dependency
Date: Sat, 18 Feb 2023 06:09:57 +0000
Message-ID: <216399.c1435495817@nixpkgs.nixlore.dev>
In-Reply-To: <216399@nixpkgs.nixlore.dev>
References: <216399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216399#issuecomment-1435495817
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216399` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- rtabmap

  10 packages built:

- ceres-solver
- colmap
- colmapWithCuda
- openmvs
- openturns
- python310Packages.opensfm
- python310Packages.openturns
- python311Packages.opensfm
- python311Packages.openturns
- xfitter

rtabmap build also fails on master (https://github.com/NixOS/nixpkgs/issues/216919)
