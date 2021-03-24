From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catgirl: init at 1.6
Date: Wed, 24 Mar 2021 16:05:57 +0000
Message-ID: <115159.rc600632141@nixpkgs.nixlore.dev>
In-Reply-To: <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
References: <115159@nixpkgs.nixlore.dev> <115159.patch.96b9e5353e6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115159#discussion_r600632141
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/catgirl/default.nix b/pkgs/applications/networking/irc/catgirl/default.nix
> @@ -0,0 +1,23 @@
> +{lib, stdenv, fetchurl, ncurses, libressl, man, pkg-config, ctags}:

(optional)
```suggestion
{ ctags, fetchurl, lib, libressl, man, ncurses, pkg-config, stdenv }:
```
