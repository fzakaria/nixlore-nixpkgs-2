From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 07 Jan 2021 17:32:26 +0000
Message-ID: <108562.rc553476271@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552651642@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552651642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r553476271
X-GitHub-Login: ravenjoad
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

AH! That's what you meant! I wasn't quite sure what you were referring to before.

When writing the mk-octave-derivation.nix file, I was mirroring python's [mk-python-derivation.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix). So I wasn't quite sure what I was doing (and I still don't).

But, octave can already be built for other architectures. It looks that Debian has an aarch64 version of octave (see [here](https://packages.debian.org/sid/arm64/octave/filelist)).
