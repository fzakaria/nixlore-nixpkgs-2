From: "mofrim" <mofrim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] googleearth-pro: fix xkb keyboard and use nixpkgs libs
Date: Sun, 25 Apr 2021 10:27:54 +0000
Message-ID: <120449.rc619791623@nixpkgs.nixlore.dev>
In-Reply-To: <120449.patch.0cf4190344d1@nixpkgs.nixlore.dev>
References: <120449@nixpkgs.nixlore.dev> <120449.patch.0cf4190344d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120449#discussion_r619791623
X-GitHub-Login: mofrim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
> @@ -1,41 +1,54 @@
> [...]
> -    zlib
> -    fontconfig
> -    libproxy
> -    libxml2
> -    dbus
> -    gst_all_1.gstreamer
> -    gst_all_1.gst-plugins-base
> -  ];

Is this just not the canonical way of adding / pathing the right deps into the binary, or there any other downsides to using `lib.makeLibraryPath` ?
