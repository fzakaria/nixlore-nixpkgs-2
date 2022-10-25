From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.nautilus: use the gtk4 FileChooser settings schema (fixes crash-on-start)
Date: Tue, 25 Oct 2022 21:08:31 +0000
Message-ID: <195985.c1291145942@nixpkgs.nixlore.dev>
In-Reply-To: <195985@nixpkgs.nixlore.dev>
References: <195985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195985#issuecomment-1291145942
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe Icon themes do not really have anything to do with specific versions of GTK. `gtk3` is used there for the program for rebuilding the cache but the cache format did not change between GTK 3 and GTK 4 so it should not really matter.

Theme engines are GTK 2 thing so that is not relevant either. In fact, with libadwaita, custom theme will not be used, unless you explicitly force it using `GTK_THEME` environment variable. But that is really only meant for debugging.
