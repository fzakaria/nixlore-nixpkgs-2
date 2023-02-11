From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workbench: init at 43.3
Date: Sat, 11 Feb 2023 13:44:34 +0000
Message-ID: <208866.rc1103629795@nixpkgs.nixlore.dev>
In-Reply-To: <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
References: <208866@nixpkgs.nixlore.dev> <208866.patch.17de7db78367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208866#discussion_r1103629795
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/workbench/default.nix b/pkgs/development/tools/workbench/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  nativeBuildInputs = [
> +    blueprint-compiler
> +    desktop-file-utils
> +    meson
> +    ninja
> +    pkg-config
> +    vala
> +  ];

At minimum, you will want `wrapGAppsHook4`. And probably whatever libraries are is in GNOME platform to make it more useful.
