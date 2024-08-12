From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgweather: enable introspection on cross builds
Date: Mon, 12 Aug 2024 20:37:38 +0000
Message-ID: <251956.c2284864054@nixpkgs.nixlore.dev>
In-Reply-To: <251956@nixpkgs.nixlore.dev>
References: <251956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251956#issuecomment-2284864054
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Artturin revisiting this a year later, i enabled introspection for all builds, regardless of endianness. i'm not sure why i thought endianness would be an issue when i made this. either way, if introspection _is_ broken for big-endian build -> little-endian host, then they're no worse off with this patch than without it.

In the cross channel `@cleverca22` said that `qemu-user` can't do cross-endian
but that's not something to fix here but in `lib/systems/default.nix`
https://matrix.to/#/!ayCRiZriCVtuCUpeLp:nixos.org/$jbrvoBkffnbx_D0p0SiKmFk13orveUqtEz5px0cq-jA?via=nixos.org&via=matrix.org&via=tchncs.de
