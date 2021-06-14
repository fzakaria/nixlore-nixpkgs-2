From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retro-gtk: init at 1.0.2
Date: Mon, 14 Jun 2021 17:44:19 +0000
Message-ID: <124168.rc651150820@nixpkgs.nixlore.dev>
In-Reply-To: <124168.rc647753808@nixpkgs.nixlore.dev>
References: <124168@nixpkgs.nixlore.dev> <124168.rc647753808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124168#discussion_r651150820
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/retro-gtk/default.nix b/pkgs/development/libraries/retro-gtk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://gnome/sources/retro-gtk/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> +    sha256 = "1lnb7dwcj3lrrvdzd85dxwrlid28xf4qdbrgfjyg1wn1z6sv063i";
> +  };
> +
> +  nativeBuildInputs = [
> +    meson cmake pkg-config vala gtk-doc ninja

you are right, it wasn't
