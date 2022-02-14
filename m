From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon (Gala) spamming logs with assertion failures (clutter_paint_volume_set_width)
Date: Mon, 14 Feb 2022 12:45:31 +0000
Message-ID: <159981.c1039044517@nixpkgs.nixlore.dev>
In-Reply-To: <159981@nixpkgs.nixlore.dev>
References: <159981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159981#issuecomment-1039044517
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I am reading this correctly, Gala uses the Mutter fork of Clutter.

Here are the asserts that I am hitting:

* https://gitlab.gnome.org/GNOME/mutter/-/blob/b7f7b82b891a702aa55b33ba8a33054829b92509/clutter/clutter/clutter-paint-volume.c#L257
* https://gitlab.gnome.org/GNOME/mutter/-/blob/b7f7b82b891a702aa55b33ba8a33054829b92509/clutter/clutter/clutter-paint-volume.c#L350
