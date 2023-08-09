From: "foolnotion" <foolnotion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boilr: init at 1.9.4
Date: Wed, 09 Aug 2023 13:55:35 +0000
Message-ID: <247991.rc1288524207@nixpkgs.nixlore.dev>
In-Reply-To: <247991.rc1288518864@nixpkgs.nixlore.dev>
References: <247991@nixpkgs.nixlore.dev> <247991.rc1288518864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247991#discussion_r1288524207
X-GitHub-Login: foolnotion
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

would it be better to just not specify the platform? according to the manual:

> If no platform is specified, the package does not have prebuilt binaries
