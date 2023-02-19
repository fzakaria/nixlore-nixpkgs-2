From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Sun, 19 Feb 2023 01:55:51 +0000
Message-ID: <217060.rc1111135686@nixpkgs.nixlore.dev>
In-Reply-To: <217060.patch.33f834312c27@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.patch.33f834312c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1111135686
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
> @@ -0,0 +1,54 @@
> +{ lib

I'm not sure if this should be placed where listparser was and if it should be packaged differently since it's not *just* a Python library.
