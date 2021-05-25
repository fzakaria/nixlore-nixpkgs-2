From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Tue, 25 May 2021 16:57:55 +0000
Message-ID: <124333.rc638990021@nixpkgs.nixlore.dev>
In-Reply-To: <124333.patch.ff8752a60361@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev> <124333.patch.ff8752a60361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#discussion_r638990021
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lib2geom/default.nix b/pkgs/development/libraries/lib2geom/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    description = "Easy to use 2D geometry library in C++";
> +    homepage = "https://gitlab.com/inkscape/lib2geom";
> +    license = [ licenses.lgpl21 licenses.mpl11 ];

The license is now called `lgpl21Only`.
