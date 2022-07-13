From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresql: Remove dev dependencies from closure
Date: Wed, 13 Jul 2022 14:14:09 +0000
Message-ID: <179962.rc920132509@nixpkgs.nixlore.dev>
In-Reply-To: <179962.rc920015540@nixpkgs.nixlore.dev>
References: <179962@nixpkgs.nixlore.dev> <179962.rc920015540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179962#discussion_r920132509
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix b/pkgs/data/sgml+xml/schemas/sgml-dtd/docbook/4.2.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +let
> +
> +  src = fetchurl {
> +    url = "http://www.oasis-open.org/docbook/sgml/4.2/docbook-4.2.zip";

This is fixed version of an ancient standard, there will be no updates.
