From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.control-lock: Add package
Date: Fri, 01 Apr 2022 07:59:00 +0000
Message-ID: <166520.rc840332599@nixpkgs.nixlore.dev>
In-Reply-To: <166520.rc839134984@nixpkgs.nixlore.dev>
References: <166520@nixpkgs.nixlore.dev> <166520.rc839134984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166520#discussion_r840332599
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/control-lock/default.nix b/pkgs/applications/editors/emacs/elisp-packages/control-lock/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  name = "control-lock";
> +
> +  src = fetchurl {
> +    url = "http://emacswiki.org/emacs/download/control-lock.el";

You can use this mirror https://github.com/emacsmirror/emacswiki.org/tree/master
