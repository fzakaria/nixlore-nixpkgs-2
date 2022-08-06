From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.univers: init at 30.7.0
Date: Sat, 06 Aug 2022 07:37:31 +0000
Message-ID: <182562.rc939497425@nixpkgs.nixlore.dev>
In-Reply-To: <182562.rc939448108@nixpkgs.nixlore.dev>
References: <182562@nixpkgs.nixlore.dev> <182562.rc939448108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182562#discussion_r939497425
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/univers/default.nix b/pkgs/development/python-modules/univers/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  dontConfigure = true; # ./configure tries to setup virtualenv and downloads dependencies
> +
> +  pythonImportsCheck = [ "univers" ];
> +
> +  meta = with lib; {
> +    description = "Library for parsing version ranges and expressions";
> +    homepage = "https://github.com/nexB/univers";
> +    license = with licenses; [ asl20 bsd3 mit ];

I don’t know how I should specify that. The readme states the following, which is why I added this:

> Primary license: Apache-2.0 SPDX-License-Identifier: Apache-2.0 AND BSD-3-Clause AND MIT
