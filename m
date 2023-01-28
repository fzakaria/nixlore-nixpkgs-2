From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quantlib: init at 1.29
Date: Sat, 28 Jan 2023 00:59:40 +0000
Message-ID: <212755.rc1089575586@nixpkgs.nixlore.dev>
In-Reply-To: <212755.rc1089117790@nixpkgs.nixlore.dev>
References: <212755@nixpkgs.nixlore.dev> <212755.rc1089117790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212755#discussion_r1089575586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/quantlib/default.nix b/pkgs/development/libraries/quantlib/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +, boost
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "quantlib";
> +  version = "1.29";
> +
> +  outputs = ["lib" "dev" "out" "bin"];

I was in a bit of a hurry, I pushed it without checking, I had already fixed it
