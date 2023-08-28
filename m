From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2ms: init at 2021-07-09
Date: Mon, 28 Aug 2023 12:50:31 +0000
Message-ID: <199993.rc1307383536@nixpkgs.nixlore.dev>
In-Reply-To: <199993.rc1307003561@nixpkgs.nixlore.dev>
References: <199993@nixpkgs.nixlore.dev> <199993.rc1307003561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199993#discussion_r1307383536
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oauth2ms/default.nix b/pkgs/tools/networking/oauth2ms/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {

@wentasah No. In fact it may be ideal to simply remove the `rec` part instead of converting it to a `finalAttrs` function. I would suggest doing that and testing if it still works as intended. If so, keeping it simple is probably better.
