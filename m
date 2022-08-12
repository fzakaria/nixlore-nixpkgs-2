From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexoptix-app: 5.11.0 -> 5.12.1
Date: Fri, 12 Aug 2022 13:11:00 +0000
Message-ID: <186284.rc944447848@nixpkgs.nixlore.dev>
In-Reply-To: <186284.patch.c44293e9da1e@nixpkgs.nixlore.dev>
References: <186284@nixpkgs.nixlore.dev> <186284.patch.c44293e9da1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186284#discussion_r944447848
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flexoptix-app/default.nix b/pkgs/tools/misc/flexoptix-app/default.nix
> @@ -1,12 +1,12 @@
>  { lib, appimageTools, fetchurl, nodePackages }: let
>    pname = "flexoptix-app";
> -  version = "5.11.0";
> +  version = "5.12.1";
>    name = "${pname}-${version}";

That looks only slightly redundant.
