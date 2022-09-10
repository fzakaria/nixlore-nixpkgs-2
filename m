From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkradiant: init at 1.5-2022-07-31
Date: Sat, 10 Sep 2022 22:01:00 +0000
Message-ID: <189287.rc967707530@nixpkgs.nixlore.dev>
In-Reply-To: <189287.patch.024010b18d0f@nixpkgs.nixlore.dev>
References: <189287@nixpkgs.nixlore.dev> <189287.patch.024010b18d0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189287#discussion_r967707530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gtkradiant/default.nix b/pkgs/applications/misc/gtkradiant/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +    ln -s ../lib/gtkradiant/{q3map2,q3map2_urt,q3data} $out/bin/
> +
> +    mkdir -p $out/share/pixmaps
> +    ln -s ../../lib/gtkradiant/bitmaps/icon.png $out/share/pixmaps/gtkradiant.png
> +  '';
> +
> +  meta = with lib; {
> +    inherit description;

```suggestion
    description = "Level editor for idTech games";
```
Is there some kind of homepage we can set?
