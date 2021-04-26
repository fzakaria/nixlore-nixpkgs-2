From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] punes: init at unstable-2021-04-25
Date: Mon, 26 Apr 2021 05:24:17 +0000
Message-ID: <120618.rc619980757@nixpkgs.nixlore.dev>
In-Reply-To: <120618.rc619856648@nixpkgs.nixlore.dev>
References: <120618@nixpkgs.nixlore.dev> <120618.rc619856648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120618#discussion_r619980757
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/punes/default.nix b/pkgs/misc/emulators/punes/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  configurePhase = ''
> +    runHook preConfigure
> +
> +    ./configure $configureFlags
> +
> +    runHook postConfigure
> +  '';

Found it.
