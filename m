From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow: init at 20130616
Date: Wed, 28 Oct 2020 08:00:23 +0000
Message-ID: <101831.rc513242849@nixpkgs.nixlore.dev>
In-Reply-To: <101831.rc512532343@nixpkgs.nixlore.dev>
References: <101831@nixpkgs.nixlore.dev> <101831.rc512532343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101831#discussion_r513242849
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/snow/default.nix b/pkgs/tools/security/snow/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "snow";
> +  version = "20130616";
> +
> +  makeFlags = [ "CFLAGS=-O2" ];

Ok
