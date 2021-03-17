From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide (darwin): fix or enable darwin build for many packages (6)
Date: Wed, 17 Mar 2021 19:35:09 +0000
Message-ID: <116600.rc596325210@nixpkgs.nixlore.dev>
In-Reply-To: <116600.patch.3bced99816f7@nixpkgs.nixlore.dev>
References: <116600@nixpkgs.nixlore.dev> <116600.patch.3bced99816f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116600#discussion_r596325210
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zdelta/default.nix b/pkgs/tools/compression/zdelta/default.nix
> @@ -1,16 +1,24 @@
> [...]
> -  name = "zdelta-2.1";
> -  builder = ./builder.sh;
> +  pname = "zdelta";
> +  version = "2.1";
> +
>    src = fetchurl {
> -    url = "${meta.homepage}/downloads/${name}.tar.gz";
> +    url = "http://cis.poly.edu/zdelta/downloads/${pname}-${version}.tar.gz";

Redirects to https://cse.engineering.nyu.edu/zdelta/downloads/zdelta-2.1.tar.gz and then 404s.
