From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon (Gala) spamming logs with assertion failures (clutter_paint_volume_set_width)
Date: Mon, 14 Feb 2022 12:34:37 +0000
Message-ID: <159981.c1039035648@nixpkgs.nixlore.dev>
In-Reply-To: <159981@nixpkgs.nixlore.dev>
References: <159981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159981#issuecomment-1039035648
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I understand so far:

[Clutter](https://wiki.gnome.org/Projects/Clutter) is, basically, a drawing library, somewhere in-between OpenGL/Cairo and GTK. It is deprecated btw, but it is sort of micro-maintained, and also there is a fork of it used in Mutter.

I think Gala uses Clutter for something (painting stuff?).
