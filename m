From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Thu, 08 Apr 2021 22:33:17 +0000
Message-ID: <118831.rc610164334@nixpkgs.nixlore.dev>
In-Reply-To: <118831.patch.cbf73f0803ea@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.patch.cbf73f0803ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610164334
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/R18.nix b/pkgs/development/interpreters/erlang/R18.nix
> @@ -22,8 +22,8 @@ let
>    };
>  
>  in mkDerivation {
> -  version = "18.3.4.8";
> -  sha256 = "16c0h25hh5yvkv436ks5jbd7qmxzb6ndvk64mr404347a20iib0g";
> +  version = "18.3.4.11";

> error: Package ‘openssl-1.0.2u’ in /nix/store/0va5bxj2948l0y3zihj4j0qd2zh7z8yn-source/pkgs/development/libraries/openssl/default.nix:160 is marked as insecure, refusing to evaluate.

With `NIXPKGS_ALLOW_INSECURE=1` this builds and works as expected for me on NixOS.
