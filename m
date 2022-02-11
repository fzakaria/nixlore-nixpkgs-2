From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: 2.0.14 -> 2.0.20
Date: Fri, 11 Feb 2022 09:54:46 +0000
Message-ID: <136166.rc804499753@nixpkgs.nixlore.dev>
In-Reply-To: <136166.patch.baee63f5e1af@nixpkgs.nixlore.dev>
References: <136166@nixpkgs.nixlore.dev> <136166.patch.baee63f5e1af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136166#discussion_r804499753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
> @@ -69,7 +64,7 @@ let
>  
>    self = stdenv.mkDerivation rec {
>      pname = "pipewire";
> -    version = "0.3.45";
> +    version = "0.3.43";

We can merge this after you reverted the accidental pipewire downgrade.
