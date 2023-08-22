From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libavif: add pcre2 to fix cross
Date: Tue, 22 Aug 2023 05:07:37 +0000
Message-ID: <250610.c1687436383@nixpkgs.nixlore.dev>
In-Reply-To: <250610@nixpkgs.nixlore.dev>
References: <250610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250610#issuecomment-1687436383
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like gdk-pixbuf simply doesn't support thumbnailers when cross-compiling: https://gitlab.gnome.org/GNOME/gdk-pixbuf/-/blob/master/meson.build#L376.

We should probably just disable gdk-pixbuf support in libavif when cross-compiling.
