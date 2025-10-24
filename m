From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librsvg seems to override other gdk-pixbuf loaders
Date: Fri, 24 Oct 2025 05:56:06 +0000
Message-ID: <221017.c3441186923@nixpkgs.nixlore.dev>
In-Reply-To: <221017@nixpkgs.nixlore.dev>
References: <221017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221017#issuecomment-3441186923
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inside Nixpkgs, you can use the unstable `gnome._gdkPixbufCacheBuilder_DO_NOT_USE` to combine multiple loaders.
