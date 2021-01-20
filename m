From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 20 Jan 2021 20:45:13 +0000
Message-ID: <108562.rc561289636@nixpkgs.nixlore.dev>
In-Reply-To: <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.patch.481e1d3a77e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r561289636
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
> @@ -0,0 +1,83 @@
> [...]
> +        name = "interactive-${octave.name}-environment";
> +
> +        buildCommand = ''
> +        echo >&2 ""
> +        echo >&2 "*** octave 'env' attributes are intended for interactive nix-shell sessions, not for building! ***"
> +        echo >&2 ""
> +        exit 1
> +      '';

Indentation.
