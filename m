From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phd2: init at 2.6.9dev1
Date: Sat, 31 Oct 2020 01:19:13 +0000
Message-ID: <102200.rc515438644@nixpkgs.nixlore.dev>
In-Reply-To: <102200.patch.d14952311e53@nixpkgs.nixlore.dev>
References: <102200@nixpkgs.nixlore.dev> <102200.patch.d14952311e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102200#discussion_r515438644
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/phd2/default.nix b/pkgs/applications/science/astronomy/phd2/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner = "OpenPHDGuiding";
> +    repo = "phd2";
> +    rev = "v${version}";
> +    sha256 = "1ih7m9lilh12xbhmwm9kkicaqy72mi3firl6df7m5x38n2zj3zm4";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +  buildInputs = [ cmake gtk3 wxGTK30-gtk3 curl gettext glib indilib libnova ];

cmake should belong into nativeBuildInputs, too.
