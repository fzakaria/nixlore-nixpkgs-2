From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypaper: init at 1.2
Date: Wed, 09 Aug 2023 16:11:25 +0000
Message-ID: <248147.rc1288843913@nixpkgs.nixlore.dev>
In-Reply-To: <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
References: <248147@nixpkgs.nixlore.dev> <248147.patch.76bf7dbefad6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248147#discussion_r1288843913
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waypaper/default.nix b/pkgs/applications/misc/waypaper/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  dontWrapGApps = true;
> +    preFixup = ''
> +    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
> +    '';
> +  meta = with lib; {
> +    description = "GUI wallpaper setter for Wayland-based window managers";
> +    homepage = "https://github.com/anufrievroman/waypaper";
> +    changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${version}";

Order.

```suggestion
    changelog = "https://github.com/anufrievroman/waypaper/releases/tag/${version}";
    description = "GUI wallpaper setter for Wayland-based window managers";
    homepage = "https://github.com/anufrievroman/waypaper";
```
