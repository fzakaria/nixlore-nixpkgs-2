From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] publii: init at 0.42.0
Date: Sat, 06 May 2023 14:24:55 +0000
Message-ID: <226522.rc1186704515@nixpkgs.nixlore.dev>
In-Reply-To: <226522.rc1186379644@nixpkgs.nixlore.dev>
References: <226522@nixpkgs.nixlore.dev> <226522.rc1186379644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226522#discussion_r1186704515
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/publii/default.nix b/pkgs/development/web/publii/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +, xorg
> +}: let
> +  intName = "Publii";
> +  version = "0.42.0";
> +
> +in stdenv.mkDerivation {
> +  pname = lib.strings.toLower intName;
> +  inherit version;

It is more complicated than it needs to be. The name is very unlikely to change this does not need to be variable.
