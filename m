From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacsPackages.yes-no: init at 2017-10-01
Date: Thu, 08 Sep 2022 02:41:23 +0000
Message-ID: <190159.rc965451084@nixpkgs.nixlore.dev>
In-Reply-To: <190159.patch.99c2bdeb1a97@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev> <190159.patch.99c2bdeb1a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159#discussion_r965451084
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {

Use `trivialPackage` to package Emacs code.
