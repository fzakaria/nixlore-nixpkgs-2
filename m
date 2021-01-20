From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 22:05:56 +0000
Message-ID: <108562.rc561338182@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc561300234@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc561300234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561338182
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-octave-package.nix b/pkgs/development/interpreters/octave/build-octave-package.nix
> @@ -0,0 +1,103 @@
> [...]
> +
> +    # We don't install here, because that's handled when we build the environment
> +    # together with Octave.
> +    dontInstall = true;
> +
> +    inherit meta;
> +  } // { inherit patchPhase; };
> +in lib.extendDerivation true passthru self

Ahh... I don't quite understand how it is a hack, but OK. I just removed it. Testing and checking it now.
