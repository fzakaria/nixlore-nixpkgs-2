From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 19:56:24 +0000
Message-ID: <160960.rc810676284@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549865@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810676284
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/run.sh b/pkgs/games/multimc/run.sh
> @@ -0,0 +1,39 @@
> +#!/bin/bash

> The situation is different because Steam is not FOSS. MultiMC goes against the ideas of FOSS software by imposing restrictions like this on package repositories.
> 
> Restrictions on branding material is a little annoying, but understandable.

All of the packaging restrictions imposed *are* branding restrictions. If you remove the branding, you can package the software however you like, as PolyMC has done. Maybe this goes against your ideas of FOSS software, but it's in line with the license, which does not grant anyone the rights to use trademarks, only the code. In fact, Firefox, which I think most people would agree is free software, has similar requirements regarding branding.

> Trying to add an unreproducible FOSS package to a package repository that focuses on being reproducible, however? That sure is something else.

To me, one of the great benefits of nixpkgs is that a lot of software that is stuck in the AUR on Arch, or in some overlay on Gentoo, is right here in the official repository. That's why I've made this PR instead of just making a 3rd party flake. If this is not welcome here, then I will just do it the less convenient way with a flake.
