From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tidyp: revert to fetchurl
Date: Thu, 22 Jul 2021 00:29:35 +0000
Message-ID: <130999.rc674429168@nixpkgs.nixlore.dev>
In-Reply-To: <130999.rc674428062@nixpkgs.nixlore.dev>
References: <130999@nixpkgs.nixlore.dev> <130999.rc674428062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130999#discussion_r674429168
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tidyp/default.nix b/pkgs/development/libraries/tidyp/default.nix
> @@ -1,14 +1,12 @@
> [...]
>  
> -  src = fetchFromGitHub {
> -    owner = "petdance";
> -    repo = "tidyp";
> -    rev = version;
> -    sha256 = "0jslskziwzk4hb6i640fvpnbv2zxrvim6pdx2gwx5wyc64aviskc";
> +  src = fetchurl {
> +    url = "https://github.com/downloads/petdance/tidyp/${pname}-${version}.tar.gz";

Oh I see.
