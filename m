From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.11.0 -> 1.11.1
Date: Mon, 04 Sep 2023 21:56:18 +0000
Message-ID: <253305.rc1315212137@nixpkgs.nixlore.dev>
In-Reply-To: <253305.patch.91ebe5ff7339@nixpkgs.nixlore.dev>
References: <253305@nixpkgs.nixlore.dev> <253305.patch.91ebe5ff7339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253305#discussion_r1315212137
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/localsend/default.nix b/pkgs/applications/networking/localsend/default.nix
> @@ -2,12 +2,12 @@
> [...]
> -  version = "1.11.0";
> +  version = "1.11.1";
>  
>    srcs = rec {
>      x86_64-linux = fetchurl {
>        url = "https://github.com/localsend/localsend/releases/download/v${version}/LocalSend-${version}-linux-x86-64.AppImage";
> -      hash = "sha256-IIxknLzlAjH27o54R0Zm7T8bhDRAIgh58Evs7zPMrPk=";
> +      hash = "sha256-K4M9cks0FNsCLIqQhSgUAz3tRMKng6JkZ/ZfwG2hZJA=";

I guess hash for darwin should be updated as well.
