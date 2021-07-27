From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aften: apple silicon support
Date: Tue, 27 Jul 2021 12:45:59 +0000
Message-ID: <131666.rc677413573@nixpkgs.nixlore.dev>
In-Reply-To: <131666.patch.99717c1644e0@nixpkgs.nixlore.dev>
References: <131666@nixpkgs.nixlore.dev> <131666.patch.99717c1644e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131666#discussion_r677413573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aften/default.nix b/pkgs/development/libraries/aften/default.nix
> @@ -16,6 +21,7 @@ stdenv.mkDerivation rec {
>      description = "An audio encoder which generates compressed audio streams based on ATSC A/52 specification";
>      homepage = "http://aften.sourceforge.net/";
>      license = lib.licenses.lgpl2;
> -    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];
> +    platforms = [ "i686-linux" "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
> +    maintainers = with lib.maintainers; [ angustrau ];

Please move the ``with lib;`` to meta.
