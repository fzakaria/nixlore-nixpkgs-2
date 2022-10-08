From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apache-directory-server: init at 2.0.0.AM26
Date: Sat, 08 Oct 2022 11:42:34 +0000
Message-ID: <192649.rc990631537@nixpkgs.nixlore.dev>
In-Reply-To: <192649.rc989990371@nixpkgs.nixlore.dev>
References: <192649@nixpkgs.nixlore.dev> <192649.rc989990371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192649#discussion_r990631537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/apache-directory-server/default.nix b/pkgs/servers/apache-directory-server/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, stdenv, fetchzip, adoptopenjdk-jre-openj9-bin-11, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "apache-directory-server";

No, it is the other way around. name is constructed from pname + version and if set name it overwrites them.
