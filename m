From: "thenonameguy" <thenonameguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 0.1.6 -> 0.1.11
Date: Sat, 10 Sep 2022 10:36:16 +0000
Message-ID: <190479.rc967632821@nixpkgs.nixlore.dev>
In-Reply-To: <190479.rc967533915@nixpkgs.nixlore.dev>
References: <190479@nixpkgs.nixlore.dev> <190479.rc967533915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190479#discussion_r967632821
X-GitHub-Login: thenonameguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -4,40 +4,43 @@ let
> [...]
>        shortName = "linux";
> -      sha256 = "89fe00713a4e0e9f77d8842c5e07f771bd743271746fcb755c5d98cb5c00456e";
> +      sha256 = "0wfn2aixk5f8z0g310nypg413lklbjr18nisivxzdhkx58zlcy1p";
>      };
>    };
> -  dist = dists.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
> +  dist = dists.${stdenvNoCC.hostPlatform.system} or (throw
> +    "Unsupported system: ${stdenvNoCC.hostPlatform.system}");

Mea culpa, adjusted my formatter, thanks!
