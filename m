From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] gnome-feeds: 0.16.2 -> 2.2.0
Date: Thu, 13 Apr 2023 12:21:24 +0000
Message-ID: <217060.rc1165442880@nixpkgs.nixlore.dev>
In-Reply-To: <217060.rc1111135686@nixpkgs.nixlore.dev>
References: <217060@nixpkgs.nixlore.dev> <217060.rc1111135686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217060#discussion_r1165442880
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/syndom/default.nix b/pkgs/development/python-modules/syndom/default.nix
> @@ -0,0 +1,54 @@
> +{ lib

If it is a library with python bindings it should be placed outside and converted to a python package
