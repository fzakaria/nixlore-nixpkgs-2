From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ipopt: 3.12.13 -> 3.14.5
Date: Mon, 28 Feb 2022 20:34:19 +0000
Message-ID: <161980.rc816230451@nixpkgs.nixlore.dev>
In-Reply-To: <161980.patch.24d4124cd42e@nixpkgs.nixlore.dev>
References: <161980@nixpkgs.nixlore.dev> <161980.patch.24d4124cd42e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161980#discussion_r816230451
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/libamplsolver/default.nix b/pkgs/development/libraries/science/math/libamplsolver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A library of routines that help solvers work with AMPL";
> +    homepage = "https://ampl.com/netlib/ampl/";
> +    license = [ licenses.mit ];
> +    platforms = platforms.unix;

The build seems to fail for darwin. Maybe restrict it to Linux?
