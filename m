From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Mon, 26 Feb 2024 21:11:21 +0000
Message-ID: <209794.rc1503304417@nixpkgs.nixlore.dev>
In-Reply-To: <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1503304417
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  sourceRoot = "xbar.app";
> +
> +  nativeBuildInputs = [ undmg ];
> +
> +  installPhase = ''
> +    mkdir -p $out/Applications/xbar.app
> +    cp -R . $out/Applications/xbar.app
> +  '';

the preInstall and postInstall hook are missing
