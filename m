From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cinnamon.cinnamon-gsettings-overrides:_Override?= =?utf-8?q?_gnome-terminal_settin=E2=80=A6?=
Date: Mon, 07 Nov 2022 12:36:25 +0000
Message-ID: <200018.rc1015370285@nixpkgs.nixlore.dev>
In-Reply-To: <200018.patch.1528a7ca86b1@nixpkgs.nixlore.dev>
References: <200018@nixpkgs.nixlore.dev> <200018.patch.1528a7ca86b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200018#discussion_r1015370285
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix b/pkgs/desktops/cinnamon/cinnamon-gsettings-overrides/default.nix
> @@ -35,9 +36,18 @@ let
> [...]
>      cinnamon-settings-daemon
>      cinnamon-common
> +    gnome.gnome-terminal
>      gtk3
>    ] ++ extraGSettingsOverridePackages;
>  
> +  gsettingsOverrides = ''
> +    # https://github.com/NixOS/nixpkgs/issues/200017

you could also directly mention the fedora defaults aswell, but since they're linked in the issue aswell idk if it's necesarry
