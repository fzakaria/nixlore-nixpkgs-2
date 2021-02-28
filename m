From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove me as maintainer
Date: Sun, 28 Feb 2021 19:08:28 +0000
Message-ID: <114676.rc584344962@nixpkgs.nixlore.dev>
In-Reply-To: <114676.patch.ea5639fcf484@nixpkgs.nixlore.dev>
References: <114676@nixpkgs.nixlore.dev> <114676.patch.ea5639fcf484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114676#discussion_r584344962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/appmenu-gtk-module.nix
> @@ -26,6 +26,5 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Port of the Unity GTK Module";
>      license = licenses.lgpl3;

```suggestion
    license = licenses.lgpl3;
    maintainers = with lib.maintainers; [ ];
```
