From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: init at 6.61.0
Date: Sat, 05 Aug 2023 23:02:27 +0000
Message-ID: <242065.rc1285132162@nixpkgs.nixlore.dev>
In-Reply-To: <242065@nixpkgs.nixlore.dev>
References: <242065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242065#discussion_r1285132162
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/alttab-macos/default.nix b/pkgs/tools/misc/alttab-macos/default.nix
> @@ -0,0 +1,35 @@
> +{ lib
> +, stdenvNoCC
> +, fetchurl
> +, unzip
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +  pname = "alttab-macos";
> +  version = "6.60.0";

6.61.0 is out.
