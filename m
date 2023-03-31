From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayfire: 0.7.2 -> 0.7.5
Date: Fri, 31 Mar 2023 22:11:13 +0000
Message-ID: <220714.rc1154947017@nixpkgs.nixlore.dev>
In-Reply-To: <220714.patch.790f3ca188e5@nixpkgs.nixlore.dev>
References: <220714@nixpkgs.nixlore.dev> <220714.patch.790f3ca188e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220714#discussion_r1154947017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -1,33 +1,89 @@
> [...]
> +    libxkbcommon
> +    wayland-protocols
> +    mesa
> +    xorg.xcbutilwm
> +    libevdev
> +  ];
> +
> +  propagatedBuildInputs = [

Do we really need to propagate all of them?
