From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Postman: fix and add libuuid as dependency
Date: Sat, 04 Jul 2020 19:12:55 +0000
Message-ID: <91933.rc449798097@nixpkgs.nixlore.dev>
In-Reply-To: <91933.patch.f56472d93a02@nixpkgs.nixlore.dev>
References: <91933@nixpkgs.nixlore.dev> <91933.patch.f56472d93a02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91933#discussion_r449798097
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/postman/default.nix b/pkgs/development/web/postman/default.nix
> @@ -1,6 +1,6 @@
>  { stdenv, fetchurl, makeDesktopItem, wrapGAppsHook
>  , atk, at-spi2-atk, alsaLib, cairo, cups, dbus, expat, gdk-pixbuf, glib, gtk3

```suggestion
, atk, at-spi2-atk, at-spi2-core, alsaLib, cairo, cups, dbus, expat, gdk-pixbuf, glib, gtk3
```

It looks like `at-spi2-core` is now required
