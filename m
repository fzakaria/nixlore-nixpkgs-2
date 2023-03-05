From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathgl: init at 8.0.1
Date: Sun, 05 Mar 2023 21:52:37 +0000
Message-ID: <219573.rc1125740916@nixpkgs.nixlore.dev>
In-Reply-To: <219573.rc1125735467@nixpkgs.nixlore.dev>
References: <219573@nixpkgs.nixlore.dev> <219573.rc1125735467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219573#discussion_r1125740916
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mathgl/default.nix b/pkgs/development/libraries/mathgl/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/mathgl/mathgl-${version}.tar.gz";
> +    sha256 = "sha256-yoS/lIDDntMRLpIMFs49jyiYaY9iiW86V3FBKGIqVao=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    zlib

Done
