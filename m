From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-manual-mmdoc, nixos-manual-mmdoc: init
Date: Tue, 07 Dec 2021 20:22:12 +0000
Message-ID: <108063.rc764334500@nixpkgs.nixlore.dev>
In-Reply-To: <108063@nixpkgs.nixlore.dev>
References: <108063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108063#discussion_r764334500
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-functions-docs-cm.nix b/doc/doc-support/lib-functions-docs-cm.nix
> @@ -0,0 +1,25 @@
> +# Generates the documentation for library functions via nixdoc. When you add
> +# another library file here, you also need to add it to the `doc/toc.md`.
> +{ pkgs ? import ../.. {} }:
> +
> +with pkgs; stdenv.mkDerivation {

Can this use the noCC stdenv?
