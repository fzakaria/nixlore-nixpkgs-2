From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blahtexml: init at 0.9+unstable=20200516
Date: Sun, 28 Nov 2021 18:34:06 +0000
Message-ID: <147594.rc757934269@nixpkgs.nixlore.dev>
In-Reply-To: <147594.rc757931100@nixpkgs.nixlore.dev>
References: <147594@nixpkgs.nixlore.dev> <147594.rc757931100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147594#discussion_r757934269
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/blahtexml/default.nix b/pkgs/tools/typesetting/tex/blahtexml/default.nix
> @@ -0,0 +1,44 @@
> +{ fetchFromGitHub, lib, stdenv, libiconv, texlive, xercesc }:
> +
> +stdenv.mkDerivation {
> +  pname = "blahtexml";
> +  version = "0.9+unstable=20200516";

I have updated it so that it follows the current version https://github.com/NixOS/rfcs/pull/107 (i.e. use `+date=YYYY-MM-DD`). I have seen comments about naked `unstable-` causing problems... ?
