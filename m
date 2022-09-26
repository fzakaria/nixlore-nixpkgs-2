From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackbox-terminal: init at 0.12.0
Date: Mon, 26 Sep 2022 12:42:16 +0000
Message-ID: <189425.rc979985099@nixpkgs.nixlore.dev>
In-Reply-To: <189425.patch.c504f32dcab9@nixpkgs.nixlore.dev>
References: <189425@nixpkgs.nixlore.dev> <189425.patch.c504f32dcab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189425#discussion_r979985099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix b/pkgs/applications/terminal-emulators/blackbox-terminal/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +, libadwaita
> +, pcre2
> +, libxml2
> +, librsvg
> +, callPackage
> +, python3
> +, gtk3 # For gtk-update-icon-cache
> +, desktop-file-utils # For update-desktop-database

Those commends should be in nativeBuildInputs.
