From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ragnarwm: init at 1.3.1
Date: Wed, 16 Aug 2023 05:43:42 +0000
Message-ID: <247909.rc1295403261@nixpkgs.nixlore.dev>
In-Reply-To: <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
References: <247909@nixpkgs.nixlore.dev> <247909.patch.0482394fe0eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247909#discussion_r1295403261
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/ragnarwm/default.nix b/pkgs/applications/window-managers/ragnarwm/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://ragnar-website.vercel.app";
> +    description = "Minimal, flexible & user-friendly X tiling window manager";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ sigmanificient ];
> +    changelog = "https://github.com/cococry/Ragnar/releases/tag/${finalAttrs.version}";
> +    platforms = lib.platforms.linux;

Already using `with lib` for this attrset.
```suggestion
    platforms = platforms.linux;
```
