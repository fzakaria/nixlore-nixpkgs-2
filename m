From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Mon, 08 Mar 2021 18:20:22 +0000
Message-ID: <112262.rc589645844@nixpkgs.nixlore.dev>
In-Reply-To: <112262.rc571553434@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.rc571553434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r589645844
X-GitHub-Login: ravenjoad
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

I have no idea how to maintain this. There wasn't a maintainer for this set of packages before either.
