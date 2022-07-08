From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-tui: add collection variant patch
Date: Fri, 08 Jul 2022 11:50:38 +0000
Message-ID: <170915.rc916742834@nixpkgs.nixlore.dev>
In-Reply-To: <170915.rc916254616@nixpkgs.nixlore.dev>
References: <170915@nixpkgs.nixlore.dev> <170915.rc916254616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170915#discussion_r916742834
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-tui/default.nix b/pkgs/applications/audio/spotify-tui/default.nix
> @@ -11,7 +11,40 @@ rustPlatform.buildRustPackage rec {
> [...]
> +  ];
> +
> +  preBuild = let
> +    rspotify = stdenv.mkDerivation rec {
> +      pname = "rspotify";
> +      version = "0.10.0";
> +
> +      src = fetchurl {

Oh thanks
