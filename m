From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snow: init at 20130616
Date: Tue, 27 Oct 2020 09:24:45 +0000
Message-ID: <101831.rc512532343@nixpkgs.nixlore.dev>
In-Reply-To: <101831.patch.52366ba8cadb@nixpkgs.nixlore.dev>
References: <101831@nixpkgs.nixlore.dev> <101831.patch.52366ba8cadb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101831#discussion_r512532343
X-GitHub-Login: SuperSandro2000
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

Can you move this under the fetchurl? Then it follow a more logical order.
