From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-2048: init at 3.38.2
Date: Thu, 27 Jan 2022 10:06:21 +0000
Message-ID: <156978.rc793447099@nixpkgs.nixlore.dev>
In-Reply-To: <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
References: <156978@nixpkgs.nixlore.dev> <156978.patch.617d557d3bdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156978#discussion_r793447099
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/games/gnome-2048/default.nix b/pkgs/desktops/gnome/games/gnome-2048/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  inherit pname version;
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
> +    sha256 = "0s5fg4z5in1h39fcr69j1qc5ynmg7a8mfprk3mc3c0csq3snfwz2";
> +  };
> +
> +  nativeBuildInputs = [ wrapGAppsHook meson vala pkg-config ninja itstool ];

Please use one dependency per line.
