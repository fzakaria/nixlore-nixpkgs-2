From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnome3: Package all the Gnome extensions
Date: Thu, 11 Mar 2021 02:24:41 +0000
Message-ID: <108414.rc592020897@nixpkgs.nixlore.dev>
In-Reply-To: <108414.rc591954903@nixpkgs.nixlore.dev>
References: <108414@nixpkgs.nixlore.dev> <108414.rc591954903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108414#discussion_r592020897
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/update-extensions.py b/pkgs/desktops/gnome-3/extensions/update-extensions.py
> @@ -0,0 +1,188 @@
> +#!/usr/bin/env python3

Maybe add a line with
```
#!nix-shell -I nixpkgs=../../../..
```
directly below what you wrote. I think that works although it looks super ugly. (I have this from the nix-shell man page.)
