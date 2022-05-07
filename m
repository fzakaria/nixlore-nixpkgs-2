From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:35:03 +0000
Message-ID: <171959.rc867381467@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc867377014@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc867377014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867381467
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -93,8 +93,15 @@ stdenv.mkDerivation rec {
>    ARROW_XSIMD_URL = fetchFromGitHub {
>      owner = "xtensor-stack";
>      repo = "xsimd";
> -    rev = "aeec9c872c8b475dedd7781336710f2dd2666cb2";
> -    hash = "sha256-vWKdJkieKhaxyAJhijXUmD7NmNvMWd79PskQojulA1w=";
> +    rev = "7d1778c3b38d63db7cec7145d939f40bc5d859d1";

Would you mind adding a comment linking to that bit of the source? o/w it's a bit mysterious...
