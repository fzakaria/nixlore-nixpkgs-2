From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nifi: init at 1.16.0
Date: Sun, 31 Oct 2021 21:05:17 +0000
Message-ID: <143878.rc739876103@nixpkgs.nixlore.dev>
In-Reply-To: <143878@nixpkgs.nixlore.dev>
References: <143878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143878#discussion_r739876103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nifi/default.nix b/pkgs/servers/nifi/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre8 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nifi";
> +  version = "1.14.0";
> +
> +  src = fetchurl {
> +    url = "https://dlcdn.apache.org/nifi/1.14.0/nifi-1.14.0-bin.tar.gz";

Please substitute the version numbers.
