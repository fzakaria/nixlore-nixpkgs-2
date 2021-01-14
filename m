From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Thu, 14 Jan 2021 05:45:46 +0000
Message-ID: <108562.rc557056740@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc556626751@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc556626751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r557056740
X-GitHub-Login: ravenjoad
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

Sorry, on my end the diff is 4 lines (68 - 71). Can you specify which line exactly? The `meta = meta` line?
