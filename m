From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caffeine-ng: 3.5.1 -> 4.0.2
Date: Fri, 29 Jul 2022 18:04:09 +0000
Message-ID: <181628.rc933505018@nixpkgs.nixlore.dev>
In-Reply-To: <181628.patch.44916a6f49d8@nixpkgs.nixlore.dev>
References: <181628@nixpkgs.nixlore.dev> <181628.patch.44916a6f49d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181628#discussion_r933505018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/caffeine-ng/default.nix b/pkgs/tools/X11/caffeine-ng/default.nix
> @@ -1,53 +1,90 @@
> [...]
>    buildInputs = [
> -    gdk-pixbuf gobject-introspection libnotify gtk3
> -    python3Packages.setuptools-scm
> +    libappindicator-gtk3
> +    libnotify
> +    gobject-introspection
> +    gtk3
> +    setuptools-scm

that goes into nativeBuildInputs
