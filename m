From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME_42_=E2=86=92_43?=
Date: Sun, 14 Aug 2022 09:42:41 +0000
Message-ID: <182618.rc945260051@nixpkgs.nixlore.dev>
In-Reply-To: <182618.rc945169983@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev> <182618.rc945169983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618#discussion_r945260051
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/gnome.nix b/nixos/modules/services/x11/desktop-managers/gnome.nix
> @@ -547,7 +547,7 @@ in
>  
>        # Let nautilus find extensions
>        # TODO: Create nautilus-with-extensions package
> -      environment.sessionVariables.NAUTILUS_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-3.0";
> +      environment.sessionVariables.NAUTILUS_EXTENSION_DIR = "${config.system.path}/lib/nautilus/extensions-4";

Not without IFD or storing it in passthru.
