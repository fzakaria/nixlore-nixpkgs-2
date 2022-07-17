From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Sun, 17 Jul 2022 17:56:03 +0000
Message-ID: <181819.rc922875648@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#discussion_r922875648
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
> @@ -21,7 +21,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "libadwaita";
> -  version = "1.1.3";
> +  version = "1.2.alpha";

Please move that into a overwrite for bottles if it is really required.
