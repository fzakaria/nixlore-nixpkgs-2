From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karlender: 0.9.2 -> 0.10.3
Date: Sat, 09 Sep 2023 14:13:38 +0000
Message-ID: <242295.rc1320574989@nixpkgs.nixlore.dev>
In-Reply-To: <242295.patch.d3650c779ff8@nixpkgs.nixlore.dev>
References: <242295@nixpkgs.nixlore.dev> <242295.patch.d3650c779ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242295#discussion_r1320574989
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/karlender/default.nix b/pkgs/applications/office/karlender/default.nix
> @@ -6,38 +6,67 @@
> [...]
>  , wrapGAppsHook4
>  , glib
> +, dbus
>  , tzdata
>  }:
>  
> +let
> +  cargo-gra = rustPlatform.buildRustPackage rec {

Maybe this package should be added in `all-packages.nix`?
