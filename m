From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Sat, 08 May 2021 16:52:13 +0000
Message-ID: <104160.rc628771864@nixpkgs.nixlore.dev>
In-Reply-To: <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r628771864
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-os-shell/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchFromGitHub, nodePackages, glib, substituteAll, gjs }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "pop-os-shell";

:raising_hand: Having looked inside ` pkgs/desktops/gnome-3/extensions`, it appears all extensions are prefixed with `gnome-shell-extension-`, what are your thoughts on renaming?
```suggestion
  pname = "gnome-shell-extension-pop-os-shell";
```
