From: "Unkn0wnCat" <Unkn0wnCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-theme-switcher: init at 0.1
Date: Wed, 16 Feb 2022 01:58:54 +0000
Message-ID: <160183.rc807469671@nixpkgs.nixlore.dev>
In-Reply-To: <160183.rc807464003@nixpkgs.nixlore.dev>
References: <160183@nixpkgs.nixlore.dev> <160183.rc807464003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160183#discussion_r807469671
X-GitHub-Login: Unkn0wnCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plasma-theme-switcher/default.nix b/pkgs/applications/misc/plasma-theme-switcher/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ qtbase kdeFrameworks.plasma-framework ];
> +
> +  nativeBuildInputs = [
> +    cmake
> +    extra-cmake-modules
> +  ];
> +
> +  cmakeFlags = [ "-DCMAKE_BUILD_TYPE=Release" "-DCMAKE_INSTALL_PREFIX=" ];

Will test this tomorrow, to be honest I just looked at what other packages were doing - first time creating a package :p
