From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adobe-reader (acroreader) fails with `libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file`
Date: Sun, 30 Aug 2020 17:52:05 +0000
Message-ID: <96683.c683449887@nixpkgs.nixlore.dev>
In-Reply-To: <96683@nixpkgs.nixlore.dev>
References: <96683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96683#issuecomment-683449887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably needs `gdk-pixbuf-xlib` here https://github.com/NixOS/nixpkgs/blob/b37741f8409eca68464e10107bdb920c18bf390f/pkgs/applications/misc/adobe-reader/default.nix#L23 since it was split out from gdk-pixbuf.
