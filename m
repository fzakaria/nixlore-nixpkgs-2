From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: add targetPrefix to hardcoded references to CC=cc
Date: Wed, 17 Feb 2021 00:12:53 +0000
Message-ID: <113295.rc577228139@nixpkgs.nixlore.dev>
In-Reply-To: <113295.r591731319@nixpkgs.nixlore.dev>
References: <113295@nixpkgs.nixlore.dev> <113295.r591731319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113295#discussion_r577228139
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfsm/default.nix b/pkgs/development/libraries/libfsm/default.nix
> @@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
>  
>    # note: build checks value of '$CC' to add some extra cflags, but we don't
>    # necessarily know which 'stdenv' someone chose, so we leave it alone (e.g.
> -  # if we use stdenv vs clangStdenv, we don't know which, and CC=cc in all
> +  # if we use stdenv vs clangStdenv, we don't know which, and CC=${stdenv.cc.targetPrefix}cc in all

This is a comment 😄
