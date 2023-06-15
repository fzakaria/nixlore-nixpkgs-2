From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxisf: 0.2.3 -> 0.2.8
Date: Thu, 15 Jun 2023 22:50:33 +0000
Message-ID: <233376.rc1231606450@nixpkgs.nixlore.dev>
In-Reply-To: <233376.patch.07c3776e3fe8@nixpkgs.nixlore.dev>
References: <233376@nixpkgs.nixlore.dev> <233376.patch.07c3776e3fe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233376#discussion_r1231606450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/astronomy/libxisf/default.nix b/pkgs/development/libraries/science/astronomy/libxisf/default.nix
> @@ -10,16 +10,20 @@
> [...]
>      repo = "libXISF";
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-u5EYnRO2rUV8ofLL9qfACeVvVbWXEXpkqh2Q4OOxpaQ=";
> +    hash = "sha256-YB97vMz2+cFRYq8x2Su3Eh952U6kGIVLYV7kDEd5S8g=";
>    };
>  
> +  patches = [
> +    ./0001-Fix-pkg-config-paths.patch

Please upstream this
