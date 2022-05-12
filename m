From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Thu, 12 May 2022 02:02:39 +0000
Message-ID: <172395.rc870886389@nixpkgs.nixlore.dev>
In-Reply-To: <172395.rc870383247@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev> <172395.rc870383247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r870886389
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/autoconf-cache/default.nix b/pkgs/build-support/autoconf-cache/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, gnulib, gettext, autoconf, automake }:
> +
> +stdenv.mkDerivation {

Sure, why not?
