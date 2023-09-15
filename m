From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: 1.6.0 -> 2.0.0
Date: Fri, 15 Sep 2023 02:07:50 +0000
Message-ID: <255157.rc1326700665@nixpkgs.nixlore.dev>
In-Reply-To: <255157.rc1326413741@nixpkgs.nixlore.dev>
References: <255157@nixpkgs.nixlore.dev> <255157.rc1326413741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255157#discussion_r1326700665
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/tart/default.nix b/pkgs/applications/virtualization/tart/default.nix
> @@ -10,7 +10,7 @@
>  }:
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "tart";
> -  version = "1.6.0";
> +  version = "1.12.1";
>  
>    src = fetchurl {
>      url = "https://github.com/cirruslabs/tart/releases/download/${finalAttrs.version}/tart.tar.gz";

whoops. thanks for catching that.
