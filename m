From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] josm: 17560 -> 17580
Date: Tue, 23 Mar 2021 19:57:56 +0000
Message-ID: <117398.rc599889685@nixpkgs.nixlore.dev>
In-Reply-To: <117398.patch.e7c159f21b2e@nixpkgs.nixlore.dev>
References: <117398@nixpkgs.nixlore.dev> <117398.patch.e7c159f21b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117398#discussion_r599889685
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/josm/default.nix b/pkgs/applications/misc/josm/default.nix
> @@ -1,20 +1,20 @@
> [...]
>        url = "https://josm.openstreetmap.de/download/josm-snapshot-${version}.jar";
> -      sha256 = "1ffrbg2d4s2dmc9zy9b4fbsqnp9g0pvp6vnrq7gbsmxh0y23sw56";
> +      sha256 = "05y1g48llnpbyv0r8dn3kyhcfqylsg4fbp540xn1n7sk3h17gwsw";
>      };
>      macosx = fetchurl {
> -      url = "https://josm.openstreetmap.de/download/macosx/josm-macosx-${version}.zip";
> -      sha256 = "17qrilj20bvzd8ydfjjirpqjrsbqbkxyj4q35q87z9j3pgnd1h71";
> +      url = "https://josm.openstreetmap.de/download/macosx/josm-macosx.zip";

That's definetly not acceptable in nixpkgs, we should use https://web.archive.org in such case to get versioned url. Building josm from source (#107714) could fix this.
