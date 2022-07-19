From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forge-mtg: init at 1.6.53
Date: Tue, 19 Jul 2022 06:28:45 +0000
Message-ID: <182053.rc924107942@nixpkgs.nixlore.dev>
In-Reply-To: <182053.patch.42eb5286fa93@nixpkgs.nixlore.dev>
References: <182053@nixpkgs.nixlore.dev> <182053.patch.42eb5286fa93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182053#discussion_r924107942
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/forge-mtg/default.nix b/pkgs/games/forge-mtg/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://releases.cardforge.org/forge/forge-gui-desktop/${version}/forge-gui-desktop-${version}.tar.bz2";
> +    sha256 = "sha256-rRb4PevxKMw4GN0q1oMRRsXQfgZhrNrJ3S++CuctRvA=";
> +  };
> +  sourceRoot = ".";
> +
> +  dontBuild = true;

Is there a reason to use the prebuilt release instead of pulling the source? It seems like a fairly standard maven build.
