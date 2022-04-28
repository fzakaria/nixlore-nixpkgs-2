From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 6.1 -> 6.4
Date: Thu, 28 Apr 2022 14:31:15 +0000
Message-ID: <170479.rc860964832@nixpkgs.nixlore.dev>
In-Reply-To: <170479.rc860671040@nixpkgs.nixlore.dev>
References: <170479@nixpkgs.nixlore.dev> <170479.rc860671040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170479#discussion_r860964832
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-secrets/default.nix b/pkgs/applications/misc/gnome-secrets/default.nix
> @@ -45,21 +44,17 @@ python3Packages.buildPythonApplication rec {
>      glib
>      gdk-pixbuf
>      libadwaita
> +    python3Packages.libpwquality.dev # Use python-enabled libpwquality

Since it's already a specific output path, it must not recursively check. I don't know anything about how multiple output derivations work with buildInputs though.
