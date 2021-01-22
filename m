From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedroid: init at 1.2.1
Date: Fri, 22 Jan 2021 15:16:21 +0000
Message-ID: <110433.rc562701081@nixpkgs.nixlore.dev>
In-Reply-To: <110433.patch.85007d94fbf4@nixpkgs.nixlore.dev>
References: <110433@nixpkgs.nixlore.dev> <110433.patch.85007d94fbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110433#discussion_r562701081
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/freedroid/default.nix b/pkgs/games/freedroid/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/share/icons/hicolor/32x32/apps
> +    convert graphics/paraicon.bmp $out/share/icons/hicolor/32x32/apps/freedroid.png
> +  '';
> +
> +  desktopItems = [ (makeDesktopItem {
> +    name = "${pname}";
> +    exec = "${pname}";
> +    icon = "${pname}";

```suggestion
    name = pname;
    exec = pname;
    icon = pname;
```
