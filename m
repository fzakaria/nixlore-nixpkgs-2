From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] racket: unbreak on darwin
Date: Thu, 23 Sep 2021 16:09:19 +0000
Message-ID: <138783.c925955245@nixpkgs.nixlore.dev>
In-Reply-To: <138783@nixpkgs.nixlore.dev>
References: <138783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138783#issuecomment-925955245
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just looking randomly, but it appears that function is part of gtk.
https://gitlab.gnome.org/search?search=gdk_x11_display_get_xdisplay&group_id=8&project_id=665&scope=&search_code=true&snippets=false&repository_ref=master&nav_source=navbar

I was looking randomly through nixpkgs and there appears to be another package requiring dependencies that could be linked
https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/office/timedoctor/default.nix
the 3 following give me hope
```
gtk3.dev
gtk3-x11
gtk3-x11.dev
```
