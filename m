From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Adding a frp client and server module with a test
Date: Sat, 03 Jun 2023 00:29:52 +0000
Message-ID: <235419.rc1215035393@nixpkgs.nixlore.dev>
In-Reply-To: <235419.rc1214226842@nixpkgs.nixlore.dev>
References: <235419@nixpkgs.nixlore.dev> <235419.rc1214226842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235419#discussion_r1215035393
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frp-client.nix b/nixos/modules/services/networking/frp-client.nix
> @@ -0,0 +1,82 @@
> +{ config, lib, pkgs, ... }:
> +
> +with lib;

Ups the with lib shouldn't be there, it's a unwanted pattern. Will delete line three and add lib anywhere needed.
