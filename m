From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Wed, 12 Oct 2022 00:16:01 +0000
Message-ID: <195416.rc992873384@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#discussion_r992873384
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bfcal/default.nix b/pkgs/applications/misc/bfcal/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pkg-config
> +, wrapQtAppsHook
> +, qtbase
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bfcal";
> +  version = "1.0";

This seems to be added accidentally.
