From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw-wayland-minecraft: init at unstable-2023-06-01
Date: Mon, 17 Jul 2023 10:40:42 +0000
Message-ID: <243950.rc1265170203@nixpkgs.nixlore.dev>
In-Reply-To: <243950.rc1265166224@nixpkgs.nixlore.dev>
References: <243950@nixpkgs.nixlore.dev> <243950.rc1265166224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243950#discussion_r1265170203
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix b/pkgs/development/libraries/glfw/3.x-wayland-minecraft.nix
> @@ -0,0 +1,55 @@
> [...]
> +      url = "https://raw.githubusercontent.com/Admicos/minecraft-wayland/15f88a515c63a9716cfdf4090fab8e16543f4ebd/0003-Don-t-crash-on-calls-to-focus-or-icon.patch";
> +      hash = "sha256-NZbKh16h+tWXXnz13QcFBFaeGXMNxZKGQb9xJEahFnE=";
> +    })
> +    (fetchpatch2 {
> +      url = "https://raw.githubusercontent.com/Admicos/minecraft-wayland/15f88a515c63a9716cfdf4090fab8e16543f4ebd/0005-Add-warning-about-being-an-unofficial-patch.patch";
> +      hash = "sha256-QMUNlnlCeFz5gIVdbM+YXPsrmiOl9cMwuVRSOvlw+T0=";
> +    })
> +  ];

We disable X11 support entirely in the cmakeFlags below
