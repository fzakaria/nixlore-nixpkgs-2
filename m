From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exaile: init at 4.1.1
Date: Tue, 27 Apr 2021 11:06:33 +0000
Message-ID: <120761.rc621104018@nixpkgs.nixlore.dev>
In-Reply-To: <120761.patch.2a7446d521d2@nixpkgs.nixlore.dev>
References: <120761@nixpkgs.nixlore.dev> <120761.patch.2a7446d521d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120761#discussion_r621104018
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/exaile/default.nix b/pkgs/applications/audio/exaile/default.nix
> @@ -0,0 +1,110 @@
> +{ stdenv, lib, fetchFromGitHub
> +, gobject-introspection, makeWrapper, wrapGAppsHook
> +, gtk3, gst_all_1, python3
> +, gettext ? null, gnome3 ? null, help2man ? null, keybinder3 ? null, libnotify ? null, streamripper ? null, udisks ? null, webkitgtk ? null

```suggestion
, gettext, gnome3, help2man, keybinder3, libnotify, streamripper, udisks, webkitgtk
```
