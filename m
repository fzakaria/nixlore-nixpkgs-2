From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.control-lock: Add package
Date: Fri, 01 Apr 2022 08:00:25 +0000
Message-ID: <166520.rc840333667@nixpkgs.nixlore.dev>
In-Reply-To: <166520.rc839134984@nixpkgs.nixlore.dev>
References: <166520@nixpkgs.nixlore.dev> <166520.rc839134984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166520#discussion_r840333667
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

And BTW, the pearl-completion derivation should also be fixed.
It just didn't happen yet.
