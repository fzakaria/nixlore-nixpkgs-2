From: "tadeokondrak" <tadeokondrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-gtk: 0.37 -> 0.39
Date: Thu, 27 Jan 2022 20:36:42 +0000
Message-ID: <152044.c1023618116@nixpkgs.nixlore.dev>
In-Reply-To: <152044@nixpkgs.nixlore.dev>
References: <152044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152044#issuecomment-1023618116
X-GitHub-Login: tadeokondrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like pulse was not the only removed option:

Huh, I didn't see this because it only showed up as a warning. I fixed some other issues:
`usbids` is needed for its `usb.ids` file, but `usbids` doesn't have it (nor a pkg-config file) in nixpkgs.
I use the `hwdata` package instead.

~~`asciidoc` is used in the spice-common subproject~~ which is only used for documentation that doesn't make it to this package, removed
