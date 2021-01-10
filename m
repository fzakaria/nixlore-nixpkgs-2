From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] enigma: init at 1.21
Date: Sun, 10 Jan 2021 01:17:03 +0000
Message-ID: <108902.rc554494114@nixpkgs.nixlore.dev>
In-Reply-To: <108902.patch.725051e81cdd@nixpkgs.nixlore.dev>
References: <108902@nixpkgs.nixlore.dev> <108902.patch.725051e81cdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108902#discussion_r554494114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/enigma/default.nix b/pkgs/games/enigma/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/enigma-game/enigma-${version}.tar.gz";
> +    sha256 = "d872cf067d8eb560d3bb1cb17245814bc56ac3953ae1f12e2229c8eb6f82ce01";
> +  };
> +
> +  # patches lifted from Arch
> +  patches = [ ./src_client.cc.patch ./src_lev_Proxy.cc.patch ./src_Value.cc.patch ];

Can we fetch them via fetchpatch?
