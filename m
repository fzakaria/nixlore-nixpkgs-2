From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] remove me as maintainer
Date: Sun, 28 Feb 2021 19:09:01 +0000
Message-ID: <114676.rc584345047@nixpkgs.nixlore.dev>
In-Reply-To: <114676.patch.ea5639fcf484@nixpkgs.nixlore.dev>
References: <114676@nixpkgs.nixlore.dev> <114676.patch.ea5639fcf484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114676#discussion_r584345047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-vala-panel-appmenu-plugin/default.nix
> @@ -50,7 +50,6 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      description = "Global Menu applet for XFCE4";
>      license = licenses.lgpl3;
> -    maintainers = with maintainers; [ jD91mZM2 ];
>      broken = true;

If the package is broken and maintainerless we can remove it all together.
