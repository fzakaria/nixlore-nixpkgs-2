From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ninja: reformat expression
Date: Wed, 14 Sep 2022 00:12:43 +0000
Message-ID: <189773.rc970183198@nixpkgs.nixlore.dev>
In-Reply-To: <189773.rc967684314@nixpkgs.nixlore.dev>
References: <189773@nixpkgs.nixlore.dev> <189773.rc967684314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189773#discussion_r970183198
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/ninja/default.nix b/pkgs/development/tools/build-managers/ninja/default.nix
> @@ -1,39 +1,67 @@
> [...]
>    version = "1.11.1";
>  
>    src = fetchFromGitHub {
>      owner = "ninja-build";
>      repo = "ninja";
> -    rev = "v${version}";
> -    sha256 = "sha256-LvV/Fi2ARXBkfyA1paCRmLUwCh/rTyz+tGMg2/qEepI=";
> +    rev = "v${finalAttrs.version}";

I am being more modest here and merely getting rid of `rec`.

I will try another time.
