From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexoptix-app: 5.11.0 -> 5.12.1
Date: Fri, 12 Aug 2022 14:33:00 +0000
Message-ID: <186284.rc944527535@nixpkgs.nixlore.dev>
In-Reply-To: <186284.rc944447848@nixpkgs.nixlore.dev>
References: <186284@nixpkgs.nixlore.dev> <186284.rc944447848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186284#discussion_r944527535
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

Hrm. The `name` attribute is already exactly that concat, but it is not available within the derivation?
