From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 18:06:36 +0000
Message-ID: <248147.rc1288995927@nixpkgs.nixlore.dev>
In-Reply-To: <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev> <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#discussion_r1288995927
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${finalAttrs.version}";
> +    description = "GUI wallpaper setter for Wayland-based window managers";
> +    longDescription = ''
> +    GUI wallpaper setter for Wayland-based window managers that works as a frontend for popular backends like swaybg and swww.
> +
> +    If wallpaper does not change, make sure that swaybg or swww is installed.
> +  '';

Indentation is still wrong here.
```suggestion
    longDescription = ''
      GUI wallpaper setter for Wayland-based window managers that works as a frontend for popular backends like swaybg and swww.

      If wallpaper does not change, make sure that swaybg or swww is installed.
    '';
```
