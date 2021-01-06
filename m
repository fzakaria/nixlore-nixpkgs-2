From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 14:16:16 +0000
Message-ID: <108562.rc552651642@nixpkgs.nixlore.dev>
In-Reply-To: <108562@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552651642
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,69 @@
> [...]
> +    src = src;
> +
> +    OCTAVE_HISTFILE = "/dev/null";
> +
> +    dontUnpack = true;
> +
> +    nativeBuildInputs = [
> +      octave

I think this might warrant a comment? I wonder how python's packages handle cross compiling, where this choice might not be what we want..
