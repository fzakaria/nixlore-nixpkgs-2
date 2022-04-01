From: "hadriencaron" <hadriencaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs.pkgs.control-lock: Add package
Date: Fri, 01 Apr 2022 05:09:34 +0000
Message-ID: <166520.rc840233952@nixpkgs.nixlore.dev>
In-Reply-To: <166520.rc839134984@nixpkgs.nixlore.dev>
References: <166520@nixpkgs.nixlore.dev> <166520.rc839134984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166520#discussion_r840233952
X-GitHub-Login: hadriencaron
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

Couldn't find any "versioned" URL.
Seems we do not always require a version (ie: pkgs/applications/editors/emacs/elisp-packages/perl-completion ?)
Or would you be able to suggest a way to create my own ?
Thanks for your help, am new to this !
