From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: adobe-reader (acroreader) fails with `libgdk_pixbuf_xlib-2.0.so.0: cannot open shared object file`
Date: Sun, 30 Aug 2020 18:49:54 +0000
Message-ID: <96683.c683456120@nixpkgs.nixlore.dev>
In-Reply-To: <96683@nixpkgs.nixlore.dev>
References: <96683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96683#issuecomment-683456120
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be https://github.com/NixOS/nixpkgs/pull/60254. Try unsetting `GDK_PIXBUF_MODULE_FILE` env var.
