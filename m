From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swayosd: refactor build to install all files
Date: Sun, 23 Jul 2023 15:53:15 +0000
Message-ID: <245011.rc1271472814@nixpkgs.nixlore.dev>
In-Reply-To: <245011.patch.d0915ace9db0@nixpkgs.nixlore.dev>
References: <245011@nixpkgs.nixlore.dev> <245011.patch.d0915ace9db0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245011#discussion_r1271472814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/sway/osd.nix b/pkgs/applications/window-managers/sway/osd.nix
> @@ -21,26 +27,47 @@ rustPlatform.buildRustPackage {
> [...]
> +  meta = with lib;
> +    {
> +      description = "A GTK based on screen display for keyboard shortcuts";
> +      homepage = "https://github.com/ErikReider/SwayOSD";
> +      license = licenses.gpl3Plus;
> +      maintainers = with maintainers; [ aleksana ];
> +      platforms = platforms.linux;
> +    };

```suggestion
  meta = with lib; {
    description = "A GTK based on screen display for keyboard shortcuts";
    homepage = "https://github.com/ErikReider/SwayOSD";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ aleksana ];
    platforms = platforms.linux;
  };
```
