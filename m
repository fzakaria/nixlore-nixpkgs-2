From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.kaggle: 1.5.6 -> 1.5.9
Date: Tue, 24 Nov 2020 21:50:11 +0000
Message-ID: <103204.rc529901172@nixpkgs.nixlore.dev>
In-Reply-To: <103204.patch.b5122452956f@nixpkgs.nixlore.dev>
References: <103204@nixpkgs.nixlore.dev> <103204.patch.b5122452956f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103204#discussion_r529901172
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slugify/default.nix b/pkgs/development/python-modules/slugify/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +    };
> +
> +    meta = with stdenv.lib; {
> +      homepage = "https://github.com/zacharyvoase/slugify";
> +      description = "A generic slugifier utility, inspired by Django’s slugify template filter.";
> +      license = licenses.unlicense;
> +      platforms = platforms.all;
> +      maintainers = with maintainers; [  ];

Can you add yourself here, too?
