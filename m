From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-secrets: 6.1 -> 6.4
Date: Thu, 28 Apr 2022 16:02:32 +0000
Message-ID: <170479.rc861068724@nixpkgs.nixlore.dev>
In-Reply-To: <170479.rc860671040@nixpkgs.nixlore.dev>
References: <170479@nixpkgs.nixlore.dev> <170479.rc860671040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170479#discussion_r861068724
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnome-secrets/default.nix b/pkgs/applications/misc/gnome-secrets/default.nix
> @@ -45,21 +44,17 @@ python3Packages.buildPythonApplication rec {
>      glib
>      gdk-pixbuf
>      libadwaita
> +    python3Packages.libpwquality.dev # Use python-enabled libpwquality

It should choose dev automatically. Please give it a try.
