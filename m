From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mbedtls: 2.16.3 -> 2.16.9
Date: Sat, 30 Jan 2021 18:03:40 +0000
Message-ID: <111307.rc567283464@nixpkgs.nixlore.dev>
In-Reply-To: <111307.rc567282407@nixpkgs.nixlore.dev>
References: <111307@nixpkgs.nixlore.dev> <111307.rc567282407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111307#discussion_r567283464
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
> @@ -11,14 +11,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mbedtls";
> -  name = "mbedtls-${version}";
> -  version = "2.16.3"; # nixpkgs-update: no auto update
> +  version = "2.16.9"; # nixpkgs-update: no auto update

There was a reason to disable auto-updates: 0ee02a9d42b5fe1825b0f7cee7a9986bb4ba975d
