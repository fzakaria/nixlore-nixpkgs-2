From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] translatelocally: update, fix aarch64, add model pkgs
Date: Sat, 09 Dec 2023 21:20:13 +0000
Message-ID: <258261.rc1421572372@nixpkgs.nixlore.dev>
In-Reply-To: <258261.rc1420357414@nixpkgs.nixlore.dev>
References: <258261@nixpkgs.nixlore.dev> <258261.rc1420357414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258261#discussion_r1421572372
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/translatelocally-models/default.nix b/pkgs/misc/translatelocally-models/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    stdenv.mkDerivation {
> +      pname = "translatelocally-model-${code}";
> +      version = toString version;
> +
> +      src = fetchurl {
> +        inherit url;
> +        sha256 = checksum;
> +      };

Added and amended :+1:
