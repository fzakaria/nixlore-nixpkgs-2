From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Fri, 21 May 2021 16:29:44 +0000
Message-ID: <118232.rc637054402@nixpkgs.nixlore.dev>
In-Reply-To: <118232.rc636868363@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev> <118232.rc636868363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#discussion_r637054402
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/manuallyPackaged.nix b/pkgs/desktops/gnome/extensions/manuallyPackaged.nix
> @@ -0,0 +1,43 @@
> [...]
> +  timepp = callPackage ./timepp { };
> +  topicons-plus = callPackage ./topicons-plus { };
> +  unite = callPackage ./unite { };
> +  window-corner-preview = callPackage ./window-corner-preview { };
> +  window-is-ready-remover = callPackage ./window-is-ready-remover { };
> +  workspace-matrix = callPackage ./workspace-matrix { };
> +
> +  nohotcorner = throw "gnomeExtensions.nohotcorner removed since 2019-10-09: Since 3.34, it is a part of GNOME Shell configurable through GNOME Tweaks.";

I've never touched `aliases.nix`. Where exactly should I put it and should it go in a separate commit?
