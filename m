From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 10 Mar 2021 20:53:26 +0000
Message-ID: <112262.rc591863388@nixpkgs.nixlore.dev>
In-Reply-To: <112262.rc571553434@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.rc571553434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r591863388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ufl/default.nix b/pkgs/development/python-modules/ufl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    runHook postCheck
> +  '';
> +
> +  meta = {
> +    description = "A domain-specific language for finite element variational forms";
> +    homepage = "https://fenicsproject.org/";
> +    platforms = lib.platforms.all;
> +    license = lib.licenses.lgpl3;

> There wasn't a maintainer for this set of packages before either.

Which is not great but alright.
