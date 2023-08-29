From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oauth2ms: init at 2021-07-09
Date: Tue, 29 Aug 2023 07:36:07 +0000
Message-ID: <199993.rc1308348988@nixpkgs.nixlore.dev>
In-Reply-To: <199993.rc1307003561@nixpkgs.nixlore.dev>
References: <199993@nixpkgs.nixlore.dev> <199993.rc1307003561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199993#discussion_r1308348988
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/oauth2ms/default.nix b/pkgs/tools/networking/oauth2ms/default.nix
> @@ -0,0 +1,35 @@
> +{ lib, stdenv, fetchFromGitHub, python3 }:
> +
> +stdenv.mkDerivation rec {

I have removed it. Having smaller diff in the future is just a theoretical advantage. Moreover, I guess that `finalAttrs` increases eval time a bit. Overall eval time is already too long so it's better not to increase it.
