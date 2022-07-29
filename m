From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-signald: init at 0.11.0
Date: Fri, 29 Jul 2022 14:49:56 +0000
Message-ID: <183590.rc933351670@nixpkgs.nixlore.dev>
In-Reply-To: <183590.rc932983423@nixpkgs.nixlore.dev>
References: <183590@nixpkgs.nixlore.dev> <183590.rc932983423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183590#discussion_r933351670
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-signald/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, stdenv, fetchgit, fetchFromGitHub, pidgin, glib, json-glib, signald }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "purple-signald";
> +  version = "0.11.0";
> +
> +  src = fetchgit {

fetchFromGithub seemed unable to fetch the submodules, when I tried before, but I can try again.
