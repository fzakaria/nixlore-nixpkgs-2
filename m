From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Wed, 05 Apr 2023 23:17:05 +0000
Message-ID: <222254.c1498272268@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1498272268
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think gobject-introspection makes the glib libraries like `Gio` available automatically. But it is probably best if `glib` is in `GI_TYPELIB_PATH` added by the wrapper just to be sure.
