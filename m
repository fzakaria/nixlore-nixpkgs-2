From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kstars: 3.4.3 -> 3.5.0
Date: Wed, 25 Nov 2020 12:27:39 +0000
Message-ID: <104848.rc530336391@nixpkgs.nixlore.dev>
In-Reply-To: <104848.patch.17646687c6cd@nixpkgs.nixlore.dev>
References: <104848@nixpkgs.nixlore.dev> <104848.patch.17646687c6cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104848#discussion_r530336391
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/stellarsolver/default.nix b/pkgs/development/libraries/stellarsolver/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    qtbase
> +    cfitsio
> +    gsl
> +    wcslib
> +  ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_TESTER=off"

Why did you disable this?
