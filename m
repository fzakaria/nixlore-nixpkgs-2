From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Thu, 06 May 2021 14:15:57 +0000
Message-ID: <121925.rc627461058@nixpkgs.nixlore.dev>
In-Reply-To: <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev> <121925.patch.dd9774638836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#discussion_r627461058
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -55,16 +53,20 @@ in {
> [...]
> -        export QT_QPA_PLATFORM=wayland
> +        # QT (needs qt5.qtwayland in systemPackages):
> +        export QT_QPA_PLATFORM=wayland-egl
>          export QT_WAYLAND_DISABLE_WINDOWDECORATION="1"
>          # Fix for some Java AWT applications (e.g. Android Studio),
>          # use this if they aren't displayed properly:
>          export _JAVA_AWT_WM_NONREPARENTING=1
>        '';

Not sure how much the example should cover. Maybe the links in the description are enough? `QT_WAYLAND_DISABLE_WINDOWDECORATION` and `_JAVA_AWT_WM_NONREPARENTING` might be pretty useful though.
