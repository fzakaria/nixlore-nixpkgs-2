From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plasma5: 5.22.5 -> 5.23.0
Date: Fri, 15 Oct 2021 12:41:39 +0000
Message-ID: <141670.rc729782148@nixpkgs.nixlore.dev>
In-Reply-To: <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
References: <141670@nixpkgs.nixlore.dev> <141670.patch.009738fd276c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141670#discussion_r729782148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/kscreen.nix b/pkgs/desktops/plasma-5/kscreen.nix
> @@ -12,6 +12,6 @@ mkDerivation {
>    buildInputs = [
>      kconfig kcmutils kconfigwidgets kdbusaddons kglobalaccel ki18n
>      kwidgetsaddons kxmlgui libkscreen qtdeclarative qtgraphicaleffects qtsensors
> -    kwindowsystem kdeclarative plasma-framework
> +    kwindowsystem kdeclarative plasma-framework wayland-scanner wayland

wayland-scanner goes to nativeBuildInputs IIRC you may need to add protocols to buildInputs.
