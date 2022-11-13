From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dino libsoup3
Date: Sun, 13 Nov 2022 15:50:40 +0000
Message-ID: <201036.rc1020924447@nixpkgs.nixlore.dev>
In-Reply-To: <201036.patch.8c29c86e36de@nixpkgs.nixlore.dev>
References: <201036@nixpkgs.nixlore.dev> <201036.patch.8c29c86e36de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201036#discussion_r1020924447
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gupnp/default.nix b/pkgs/development/libraries/gupnp/default.nix
> @@ -6,34 +6,31 @@
> [...]
>  , gnome
> +, python3
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "gupnp";
> -  version = "1.4.4";
> +  version = "1.6.1";

This is a BC break, and we already have `gupnp_1_6`.
