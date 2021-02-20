From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 20 Feb 2021 03:55:58 +0000
Message-ID: <105026.rc579589761@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.fe0d5a54c1d2@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.fe0d5a54c1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r579589761
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +let
> +  MacOSX-SDK = stdenvNoCC.mkDerivation rec {
> +    pname = "MacOSX-SDK";
> +    version = "11.0.0";
> +
> +    # https://swscan.apple.com/content/catalogs/others/index-10.16.merged-1.sucatalog
> +    src = fetchurl {
> +      url = "http://swcdn.apple.com/content/downloads/58/37/001-75138-A_59RXKDS8YM/12ksm19hgzscfc7cau3yhecz4vpkps7wbq/CLTools_macOSNMOS_SDK.pkg";

This link is now 404 🔍

It should be http**s** either way.
