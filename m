From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Thu, 29 Sep 2022 08:45:24 +0000
Message-ID: <192649.rc983252179@nixpkgs.nixlore.dev>
In-Reply-To: <192649.rc979073490@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.rc979073490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r983252179
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, adoptopenjdk-jre-openj9-bin-11, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "apache-directory-server";
> +  version = "2.0.0.AM26";
> +
> +  src = builtins.fetchTarball {

Thank you for the helpful explanation. I've tried `fetchurl` and it did not seem to unpack automatically. So I went with `fetchzip` instead.
