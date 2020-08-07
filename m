From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrow-cpp: 0.17.1 -> 1.0.0
Date: Fri, 07 Aug 2020 16:10:12 +0000
Message-ID: <94849.rc467134812@nixpkgs.nixlore.dev>
In-Reply-To: <94849.patch.9e0b75eaf746@nixpkgs.nixlore.dev>
References: <94849@nixpkgs.nixlore.dev> <94849.patch.9e0b75eaf746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94849#discussion_r467134812
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -32,28 +48,28 @@ in stdenv.mkDerivation rec {
>      sha256 = "1xl7z0vwbn5iycg7amka9jd6hxd8nmfk7nahi4p9w2bnw9f0wcrl";
>    };
>  
> +  ARROW_MIMALLOC_URL = fetchurl {

So jemalloc is not needed now?
