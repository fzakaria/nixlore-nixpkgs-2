From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ardour: 6.2 -> 6.3
Date: Thu, 05 Nov 2020 21:03:52 +0000
Message-ID: <99721.c722643700@nixpkgs.nixlore.dev>
In-Reply-To: <99721@nixpkgs.nixlore.dev>
References: <99721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99721#issuecomment-722643700
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah found out the reason, https://discourse.ardour.org/t/ardour-doesnt-start-but-doesnt-crash-just-hangs-there-stuck/89118. Took a while to find since I didn't have an explicit error, anyway working fine on my end after the fix `GTK2_RC_FILES=/nonexistent ardour6`.

Anyway working fine, though to silence the gtk errors one might wrap `GTK_PATH` with the `/lib/gtk-2.0` paths in `gtk2` and `gnome3.gnome-themes-extra`.
