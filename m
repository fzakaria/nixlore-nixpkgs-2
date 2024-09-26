From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Thu, 26 Sep 2024 08:10:30 +0000
Message-ID: <154610.rc1776587681@nixpkgs.nixlore.dev>
In-Reply-To: <154610.rc1775409118@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.rc1775409118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r1776587681
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/knot-resolver/manager.nix b/pkgs/servers/dns/knot-resolver/manager.nix
> @@ -0,0 +1,44 @@
> +{ lib, knot-resolver, writeText, python3 }:
> +
> +with python3.pkgs;
> +

Moved `with` to the `*Inputs` definitions.  (and ran nixfmt on this file)
