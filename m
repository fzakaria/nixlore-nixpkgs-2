From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: add more features, refactor derivation
Date: Thu, 16 Jul 2020 02:57:51 +0000
Message-ID: <90692.rc455479975@nixpkgs.nixlore.dev>
In-Reply-To: <90692.patch.77130ba51580@nixpkgs.nixlore.dev>
References: <90692@nixpkgs.nixlore.dev> <90692.patch.77130ba51580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90692#discussion_r455479975
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
> @@ -72,8 +72,6 @@ stdenv.mkDerivation rec {
>      gdk-pixbuf
>      gnome2.gtkglext
>      gnome3.webkitgtk
> -    gst-plugins-base
> -    gstreamer

Would not you need `gst_all_1.gstreamer` and the relevant plug-ins?
