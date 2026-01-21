From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Wed, 21 Jan 2026 15:53:16 +0000
Message-ID: <171666.rc2713207148@nixpkgs.nixlore.dev>
In-Reply-To: <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev> <171666.patch.d2f0b58ffce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#discussion_r2713207148
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/talloc/default.nix b/pkgs/development/libraries/talloc/default.nix
> @@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-hez55GXiD5j5lQpS6aQR4UMgvFVfolfYdpe356mx2KY=";
>    };
>  
> +  outputs = [ "out" "man" ];

Skipping this because this package is already too complex.
