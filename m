From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Wed, 11 Aug 2021 14:49:42 +0000
Message-ID: <112262.rc686906789@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r686906789
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +
> +  installCheckPhase = ''
> +    source $out/share/dolfin/dolfin.conf
> +    make runtests -j$NIX_BUILD_CORES
> +  '';
> +
> +  meta = with lib; {
> +    description = "The FEniCS Problem Solving Environment in Python and C++";

Missing maintainer.
