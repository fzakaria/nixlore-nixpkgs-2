From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Mon, 08 Mar 2021 11:59:44 +0000
Message-ID: <115328.rc589370095@nixpkgs.nixlore.dev>
In-Reply-To: <115328.rc589064699@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev> <115328.rc589064699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#discussion_r589370095
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/phppgadmin/default.nix b/pkgs/servers/web-apps/phppgadmin/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "phppgadmin-${version}";
> +  version = "7.13.0";
> +
> +  src = fetchFromGitHub {
> +    owner  = "phppgadmin";
> +    repo   = "phppgadmin";
> +    rev    = "REL_7-13-0";

Both ways work work for me and I don't have strong feelings when those little changes are not attached to my name.
