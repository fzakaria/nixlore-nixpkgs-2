From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdata: 0.10.0 -> 0.11.0
Date: Sun, 28 Nov 2021 14:37:02 +0000
Message-ID: <147695.rc757905971@nixpkgs.nixlore.dev>
In-Reply-To: <147695.patch.8b88a195712f@nixpkgs.nixlore.dev>
References: <147695@nixpkgs.nixlore.dev> <147695.patch.8b88a195712f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147695#discussion_r757905971
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/getdata/default.nix b/pkgs/development/libraries/getdata/default.nix
> @@ -1,19 +1,15 @@
> [...]
>    pname = "getdata";
> -  version = "0.10.0";
> -  src = fetchurl {
> -    url = "mirror://sourceforge/getdata/${pname}-${version}.tar.xz";
> -    sha256 = "18xbb32vygav9x6yz0gdklif4chjskmkgp06rwnjdf9myhia0iym";
> +  version = "0.11.0";
> +  src = fetchFromGitHub {
> +    owner = "ketiltrout";

Looking at the SourceForge project this seems to be the same owner: https://sourceforge.net/projects/getdata/
