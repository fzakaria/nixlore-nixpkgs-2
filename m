From: "LouisDK1" <LouisDK1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Tue, 18 Aug 2020 18:35:44 +0000
Message-ID: <95412.rc472401722@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471446586@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471446586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r472401722
X-GitHub-Login: LouisDK1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "0fp8d38sjxpx8xpq0hxm67p7clhc3cbag581srxba6rhdcj5brkd";
> +  };
> +  sourceRoot = "source/subprojects/appmenu-gtk-module";
> +  nativeBuildInputs = [ meson cmake pkg-config systemd gtk-doc ninja ];
> +  buildInputs = [ glib gtk2 gtk3 ];
> +
> +   mesonFlags = [
> +    "-DGTK3_INCLUDE_GDK="

Removed.
