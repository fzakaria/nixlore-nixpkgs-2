From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] kodi: plugins cleanup
Date: Thu, 11 Mar 2021 01:44:50 +0000
Message-ID: <115871.rc592006323@nixpkgs.nixlore.dev>
In-Reply-To: <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
References: <115871@nixpkgs.nixlore.dev> <115871.patch.901b43d439db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115871#discussion_r592006323
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
> @@ -0,0 +1,251 @@
> [...]
> +      lirc
> +    ]
> +    ++ lib.optional x11Support [
> +      libX11 xorgproto libXt libXmu libXext.dev libXdmcp
> +      libXinerama libXrandr.dev libXtst libXfixes
> +    ]
> +    ++ lib.optional  dbusSupport     dbus
> +    ++ lib.optional joystickSupport cwiid

```suggestion
    ++ lib.optional  joystickSupport cwiid
```
