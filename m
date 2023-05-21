From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyrus-sasl-xoauth2: init at 0.2
Date: Sun, 21 May 2023 07:09:02 +0000
Message-ID: <199985.rc1199709637@nixpkgs.nixlore.dev>
In-Reply-To: <199985.rc1199699004@nixpkgs.nixlore.dev>
References: <199985@nixpkgs.nixlore.dev> <199985.rc1199699004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199985#discussion_r1199709637
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix b/pkgs/development/libraries/cyrus-sasl-xoauth2/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchFromGitHub, autoconf, libtool, automake, cyrus_sasl }:
> +
> +with lib;

Good point. Fixed.
