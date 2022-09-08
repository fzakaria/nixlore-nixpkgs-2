From: "jcs090218" <jcs090218@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] emacsPackages.yes-no: init at 2017-10-01
Date: Thu, 08 Sep 2022 07:09:17 +0000
Message-ID: <190159.rc965583824@nixpkgs.nixlore.dev>
In-Reply-To: <190159.rc965451084@nixpkgs.nixlore.dev>
References: <190159@nixpkgs.nixlore.dev> <190159.rc965451084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190159#discussion_r965583824
X-GitHub-Login: jcs090218
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/yes-no/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {

You mean `trivialBuild`?
