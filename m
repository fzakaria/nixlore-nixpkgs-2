From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflogs: init at 8.3.42
Date: Fri, 03 Nov 2023 12:48:58 +0000
Message-ID: <248403.rc1381636738@nixpkgs.nixlore.dev>
In-Reply-To: <248403.r1712605656@nixpkgs.nixlore.dev>
References: <248403@nixpkgs.nixlore.dev> <248403.r1712605656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248403#discussion_r1381636738
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/fflogs/default.nix b/pkgs/games/fflogs/default.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, appimageTools
> +, fetchurl
> +}:
> +
> +let
> +  pname = "fflogs";
> +  version = "7.0.124";

7.0.127 has been released by now.
