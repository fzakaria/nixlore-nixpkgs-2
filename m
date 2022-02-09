From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_contrast:_0.0.3_=E2=86=92_0.0.5?=
Date: Wed, 09 Feb 2022 04:09:08 +0000
Message-ID: <158743.rc802253091@nixpkgs.nixlore.dev>
In-Reply-To: <158743.patch.324e8d212bb2@nixpkgs.nixlore.dev>
References: <158743@nixpkgs.nixlore.dev> <158743.patch.324e8d212bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158743#discussion_r802253091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/contrast/default.nix b/pkgs/applications/accessibility/contrast/default.nix
> @@ -47,29 +46,32 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapGAppsHook
> +    wrapGAppsHook4
>      glib # for glib-compile-resources
>    ];
>  
>    buildInputs = [
>      cairo
>      dbus

Do we still need dbus when they switched to zbus: https://gitlab.gnome.org/World/design/contrast/-/commit/33b28cc651ecea7f61be1a081107379c5511369a
