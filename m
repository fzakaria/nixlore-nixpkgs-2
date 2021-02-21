From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msitools: 0.98 -> 0.99
Date: Sun, 21 Feb 2021 18:43:52 +0000
Message-ID: <113905.rc579847785@nixpkgs.nixlore.dev>
In-Reply-To: <113905.patch.907768d92c40@nixpkgs.nixlore.dev>
References: <113905@nixpkgs.nixlore.dev> <113905.patch.907768d92c40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113905#discussion_r579847785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/msitools/default.nix b/pkgs/development/tools/misc/msitools/default.nix
> @@ -1,16 +1,16 @@
> [...]
>      url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "19wb3n3nwkpc6bjr0q3f1znaxsfaqgjbdxxnbx8ic8bb5b49hwac";
> +    sha256 = "sha256-DMTS4NEI+m8rQIW5qX3VvG2fyt7N2TPyCU+Guv2+hf4=";
>    };
>  
> -  nativeBuildInputs = [ intltool pkg-config ];
> -  buildInputs = [ glib libgsf libuuid gcab bzip2 ];
> +  nativeBuildInputs = [ bison gnome3.vala intltool meson ninja pkgconfig ];

```suggestion
  nativeBuildInputs = [ bison gnome3.vala intltool meson ninja pkg-config ];
```
