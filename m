From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] citrix_workspace: add more features, refactor derivation
Date: Thu, 16 Jul 2020 09:38:54 +0000
Message-ID: <90692.rc455658188@nixpkgs.nixlore.dev>
In-Reply-To: <90692.rc455479975@nixpkgs.nixlore.dev>
References: <90692@nixpkgs.nixlore.dev> <90692.rc455479975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90692#discussion_r455658188
X-GitHub-Login: Ma27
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

`/nix/store/icmf946gs54m6hzacrydvjfg830abd71-gstreamer-1.16.2/lib` is actually in the RPATH of libraries which need that.
