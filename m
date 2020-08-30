From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adobe-reader (acroreader) fails with `libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file`
Date: Sun, 30 Aug 2020 18:31:51 +0000
Message-ID: <96683.c683454275@nixpkgs.nixlore.dev>
In-Reply-To: <96683@nixpkgs.nixlore.dev>
References: <96683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96683#issuecomment-683454275
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a 32 bit app so you would need `pkgsi686Linux.gdk-pixbuf-xlib`. But I am not sure if replacing it is enough, you might need to include both. But it is propagated so it will probably work even when incorrect.
