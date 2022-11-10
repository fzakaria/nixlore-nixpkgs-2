From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] gdal: 3.4.2 -> 3.5.2
Date: Thu, 10 Nov 2022 03:39:44 +0000
Message-ID: <179406.c1309725671@nixpkgs.nixlore.dev>
In-Reply-To: <179406@nixpkgs.nixlore.dev>
References: <179406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1309725671
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Definitely recognize that `mapnik/box2d.hpp` error though.
> 
> Should be an easy fix: [mapnik/mapnik@f13848e](https://github.com/mapnik/mapnik/commit/f13848e2108c4863da2adb243284392a3a157885)

[This](https://github.com/openstreetmap/tirex/pull/54) fixes the problem but the missing dependencies mentioned in https://github.com/NixOS/nixpkgs/pull/179406#issuecomment-1299514154 are still a problem.
I think I'm done fixing things here and will leave `perlPackages.Tirex` and `t-rex` to people who care about those pieces of software.
