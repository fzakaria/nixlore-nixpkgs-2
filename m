From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 13 Jan 2021 15:50:39 +0000
Message-ID: <108562.rc556626082@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552651642@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552651642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r556626082
X-GitHub-Login: FRidh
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

I'd say don't bother with cross at this point. I highly doubt anyone will want to cross-compile octave anytime soon other than for the fun of it.
