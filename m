From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keycloak: 20.0.5 -> 21.1.1, keycloak-metrics-spi: 2.5.3 -> 3.0.0
Date: Sat, 13 May 2023 13:21:06 +0000
Message-ID: <229344.rc1192983791@nixpkgs.nixlore.dev>
In-Reply-To: <229344.rc1192983294@nixpkgs.nixlore.dev>
References: <229344@nixpkgs.nixlore.dev> <229344.rc1192983294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229344#discussion_r1192983791
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix b/pkgs/servers/keycloak/keycloak-metrics-spi/default.nix
> @@ -2,11 +2,11 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "keycloak-metrics-spi";
> -  version = "2.5.3";
> +  version = "2.3.0";

While you fix this, please add the [changelog](https://github.com/aerogear/keycloak-metrics-spi/releases/tag/3.0.0) to the commit message as well.
