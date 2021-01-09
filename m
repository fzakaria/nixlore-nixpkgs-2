From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Sat, 09 Jan 2021 13:51:30 +0000
Message-ID: <108562.rc554429611@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r554429611
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,73 @@
> +# Generic builder for GNU Octave libraries.
> +# This is a file that contains nested functions. The first, outer, function
> +# is the library- and package-wide details, such as the nixpkgs library, any
> +# additional configuration provided, and the namePrefix to use (based on the
> +# pname and version of Octave), the octave package, etc.
> +
> +{ pkgs

Not used if I read the file correctly.
