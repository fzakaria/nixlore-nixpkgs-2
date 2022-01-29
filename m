From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yadm: use resholvePackage
Date: Sat, 29 Jan 2022 01:01:13 +0000
Message-ID: <154190.rc794974438@nixpkgs.nixlore.dev>
In-Reply-To: <154190.patch.b253b1566701@nixpkgs.nixlore.dev>
References: <154190@nixpkgs.nixlore.dev> <154190.patch.b253b1566701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154190#discussion_r794974438
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/yadm/default.nix b/pkgs/applications/version-management/yadm/default.nix
> @@ -31,6 +56,72 @@ stdenv.mkDerivation rec {
> [...]
> +        "exec" = [ "$YADM_BOOTSTRAP" ]; # yadm bootstrap script
> +
> +        # not in nixpkgs
> +        "$ENVTPL_PROGRAM" = true;
> +        "$LSB_RELEASE_PROGRAM" = true;
> +      };
> +      /*
> +      TODO: these should be dropped as fast as they can be dealt

should be dropped fast ?
the `as fast as` with a sentence after feels weird to me.
