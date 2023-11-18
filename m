From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sat, 18 Nov 2023 13:56:08 +0000
Message-ID: <247766.c1817516120@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1817516120
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS module actually currently relies on having `/etc/xdg` in `XDG_CONFIG_DIRS`

Oh, you are right. I missed that.

> is it preferred for the module to use sysconfdir instead?

Looking at [the implementation](https://github.com/flatpak/xdg-desktop-portal/blob/1.18.1/src/portal-impl.c#L437-L465), I guess `/etc/xdg` is preferred for XDG compliant apps, though `/etc` should work as well, since it is documented in the manual page.
