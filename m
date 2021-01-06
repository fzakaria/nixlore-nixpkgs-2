From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] Octave modules
Date: Wed, 06 Jan 2021 22:16:39 +0000
Message-ID: <108562.rc552991836@nixpkgs.nixlore.dev>
In-Reply-To: <108562.rc552577480@nixpkgs.nixlore.dev>
References: <108562@nixpkgs.nixlore.dev> <108562.rc552577480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108562#discussion_r552991836
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/mk-octave-derivation.nix b/pkgs/development/interpreters/octave/mk-octave-derivation.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +, ... } @ attrs:
> +
> +let
> +  self = stdenv.mkDerivation {
> +    packageName = "${fullLibName}";
> +    name = "${namePrefix}-${fullLibName}";
> +    src = src;

See https://github.com/NixOS/nixpkgs/pull/108562/commits/c5fbd616593527c97c34f5c7e2fd556cee95dd25
