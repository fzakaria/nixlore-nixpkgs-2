From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: fix building on darwin
Date: Thu, 29 Oct 2020 17:39:38 +0000
Message-ID: <102059.c718912478@nixpkgs.nixlore.dev>
In-Reply-To: <102059@nixpkgs.nixlore.dev>
References: <102059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102059#issuecomment-718912478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM, `xft` is a [feature option](https://gitlab.gnome.org/GNOME/pango/-/blob/c7e6f369079f60311cf241e8e05f4cd92f7c344b/meson_options.txt#L30) and from the [description](https://gitlab.freedesktop.org/xorg/lib/libxft) I assume that it only works with X11 anyway, so disabling it makes sense.

It should be disabled on auto (the default value) but that somehow broke on the last update I think.
