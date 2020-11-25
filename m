From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phd2: init at 2.6.9dev1
Date: Wed, 25 Nov 2020 02:14:00 +0000
Message-ID: <102200.rc530063119@nixpkgs.nixlore.dev>
In-Reply-To: <102200.patch.d14952311e53@nixpkgs.nixlore.dev>
References: <102200@nixpkgs.nixlore.dev> <102200.patch.d14952311e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102200#discussion_r530063119
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/phd2/default.nix b/pkgs/applications/science/astronomy/phd2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  nativeBuildInputs = [ cmake pkgconfig wrapGAppsHook ];
> +  buildInputs = [ gtk3 wxGTK30-gtk3 curl gettext glib indilib libnova ];
> +
> +  cmakeFlags = [
> +    "-DOPENSOURCE_ONLY=1"
> +  ];
> +
> +  enableParallelBuilding = true;

cmake enables that automatically.
