From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 16:21:45 +0000
Message-ID: <199709.rc1014655787@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014655787
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gssdp/default.nix b/pkgs/development/libraries/gssdp/default.nix
> @@ -8,22 +8,22 @@
> [...]
>  , gnome
>  , gssdp-tools
>  }:
>  
>  stdenv.mkDerivation rec {
>    pname = "gssdp";
> -  version = "1.4.0.1";
> +  version = "1.6.0";

This is packaged as gssdp_1_6 (and yeah we also have gupnp_1_6)
