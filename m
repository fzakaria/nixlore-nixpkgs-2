From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-shell-extension-pop-shell: init at 1.0.0
Date: Fri, 30 Oct 2020 14:49:08 +0000
Message-ID: <102150.rc515151920@nixpkgs.nixlore.dev>
In-Reply-To: <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
References: <102150@nixpkgs.nixlore.dev> <102150.patch.fcf0662807c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102150#discussion_r515151920
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix b/pkgs/desktops/gnome-3/extensions/pop-shell/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, lib, fetchFromGitHub, glib, nodePackages }:

You don't need `lib` here.
