From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: add cuda support
Date: Sat, 07 May 2022 18:35:13 +0000
Message-ID: <171959.rc867381473@nixpkgs.nixlore.dev>
In-Reply-To: <171959.rc867377035@nixpkgs.nixlore.dev>
References: <171959@nixpkgs.nixlore.dev> <171959.rc867377035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867381473
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -93,8 +93,15 @@ stdenv.mkDerivation rec {
> [...]
> +    rev = "7d1778c3b38d63db7cec7145d939f40bc5d859d1";
> +    hash = "sha256-89AysBUVnTdWyMPazeJegnQ6WEH90Ns7qQInZLMSXY4=";
> +  };
> +
> +  ARROW_SUBSTRAIT_URL = fetchFromGitHub {
> +    owner = "substrait-io";
> +    repo = "substrait";
> +    rev = "e1b4c04a1b518912f4c4065b16a1b2c0ac8e14cf";

same as https://github.com/NixOS/nixpkgs/pull/171959#discussion_r867381467
