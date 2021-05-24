From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Mon, 24 May 2021 22:51:31 +0000
Message-ID: <124299.c847402806@nixpkgs.nixlore.dev>
In-Reply-To: <124299@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#issuecomment-847402806
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `python*Packages.cartopy` is also broken by this update and would need `proj7` I guess, but I am not sure how viable a cohabitation with libraries that dependent on `proj-8.x.x` will be within the same python interpreter, I’ll have to check.

It shouldn't create a Python-related problem, but I don't know if some internal data format is incompatible or whatever.
EDIT: In particular, cartopy now uses PROJ 7 but depends on owslib, which depends on pyproj, which uses PROJ 8.
