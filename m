From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.accerciser: 3.36.1 -> 3.36.2
Date: Thu, 09 Jul 2020 22:07:15 +0000
Message-ID: <92742.c656374206@nixpkgs.nixlore.dev>
In-Reply-To: <92742@nixpkgs.nixlore.dev>
References: <92742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92742#issuecomment-656374206
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Yeah, `libwnck` will probably never support Wayland.
2. I can see that in 3.36.1 too, and I am pretty sure this worked when I last tested, perhaps some dependency (like IPython) broke compatibility.
3. Yeah, I think all wrapped scripts (that do not override the [program name](https://developer.gnome.org/glib/unstable/glib-Miscellaneous-Utility-Functions.html#g-set-prgname)) will be affected. This is Python app so it is a script.
