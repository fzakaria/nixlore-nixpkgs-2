From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: init at 1.9.4
Date: Wed, 09 Aug 2023 13:51:56 +0000
Message-ID: <247991.rc1288518864@nixpkgs.nixlore.dev>
In-Reply-To: <247991@nixpkgs.nixlore.dev>
References: <247991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247991#discussion_r1288518864
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/boilr/default.nix b/pkgs/games/boilr/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  dontPatchELF = true;
> +
> +  meta = with lib; {
> +    description =
> +      "BoilR automatically adds (almost) all your games to your Steam library (including image art)";
> +    homepage = "https://github.com/PhilipK/BoilR";
> +    licenses = with lib.licenses; [ asl20 mit];
> +    platforms = platforms.all;

specify explicitly supported platforms. I doubt this is really buildable on all (https://github.com/NixOS/nixpkgs/blob/master/lib/systems/doubles.nix)
