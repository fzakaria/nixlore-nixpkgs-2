From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipperscreen: repackage
Date: Wed, 17 May 2023 12:18:21 +0000
Message-ID: <232357.rc1196420889@nixpkgs.nixlore.dev>
In-Reply-To: <232357.patch.1ebfd5f8cfa4@nixpkgs.nixlore.dev>
References: <232357@nixpkgs.nixlore.dev> <232357.patch.1ebfd5f8cfa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232357#discussion_r1196420889
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/klipperscreen/default.nix b/pkgs/applications/misc/klipperscreen/default.nix
> @@ -1,28 +1,56 @@
> [...]
> -  nativeBuildInputs = [ wrapGAppsHook gdk-pixbuf gobject-introspection ];
> +  nativeBuildInputs = [
> +    gobject-introspection
> +  ];
>  
> -  propagatedBuildInputs = with python3Packages; [ jinja2 netifaces requests websocket-client pycairo pygobject3 mpv six dbus-python numpy pycairo ];
> +  buildInputs = [
> +    wrapGAppsHook

Pretty sure this is a `nativeBuildInput`?
