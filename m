From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 13 Jan 2021 15:51:06 +0000
Message-ID: <108562.rc556626751@nixpkgs.nixlore.dev>
In-Reply-To: <108562.r567362263@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.r567362263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r556626751
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +    # We don't install here, because that's handled when we build the environment
> +    # together with Octave.
> +    dontInstall = true;
> +
> +    meta = meta;
> +  };
> +in lib.extendDerivation true passthru self

This is a bit of a hack that was needed for Python. No need here.
