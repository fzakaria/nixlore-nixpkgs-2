From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tm: cleanup
Date: Mon, 05 Jul 2021 18:13:47 +0000
Message-ID: <129308.rc664078598@nixpkgs.nixlore.dev>
In-Reply-To: <129308.rc664054421@nixpkgs.nixlore.dev>
References: <129308@nixpkgs.nixlore.dev> <129308.rc664054421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129308#discussion_r664078598
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tm/default.nix b/pkgs/tools/system/tm/default.nix
> @@ -1,26 +1,28 @@
> [...]
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {
> +  pname = "tm";
> +  version = "0.4.1";
>  
> -  name = "tm-0.4.1";
> +  src = fetchurl {
> +    url = "http://vicerveza.homeunix.net/~viric/soft/tm/tm-${version}.tar.gz";

Thanks, updated.
