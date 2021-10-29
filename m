From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] handbrake: 1.3.3 -> 1.4.2
Date: Fri, 29 Oct 2021 13:29:07 +0000
Message-ID: <143654.rc739234082@nixpkgs.nixlore.dev>
In-Reply-To: <143654.patch.47e826ea805a@nixpkgs.nixlore.dev>
References: <143654@nixpkgs.nixlore.dev> <143654.patch.47e826ea805a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143654#discussion_r739234082
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
> @@ -7,85 +7,119 @@
> [...]
> +, gtk3 ? null
> +, libappindicator-gtk3 ? null
> +, libnotify ? null
> +, gst_all_1 ? null
> +, dbus-glib ? null
> +, udev ? null
> +, libgudev ? null
> +, hicolor-icon-theme ? null

```suggestion
, wrapGAppsHook
, intltool
, glib
, gtk3
, libappindicator-gtk3
, libnotify
, gst_all_1
, dbus-glib
, udev
, libgudev
, hicolor-icon-theme
```
