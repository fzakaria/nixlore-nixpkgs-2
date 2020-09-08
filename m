From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thermald: 2.2 -> 2.3
Date: Tue, 08 Sep 2020 21:21:37 +0000
Message-ID: <97469.rc485203113@nixpkgs.nixlore.dev>
In-Reply-To: <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
References: <97469@nixpkgs.nixlore.dev> <97469.patch.5cae66cb841d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97469#discussion_r485203113
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/thermald/default.nix b/pkgs/tools/system/thermald/default.nix
> @@ -1,24 +1,47 @@
> [...]
> + dbus,
> + dbus-glib,
> + libxml2,
> + autoconf-archive,
> + gtk-doc,
> + lzma,
> + upower,
> + libevdev }:

```suggestion
 , autoconf
 , automake
 , libtool
...
 }:
```
Commas typically go before package, and ``}:`` ends on its own line.
Try running ``nix-shell -p nixpkgs-fmt --run "path/to/this/file.nix"``
Should also be sorted alphabetically
