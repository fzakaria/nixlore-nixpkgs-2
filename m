From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen fails to build on unstable
Date: Thu, 07 Jan 2021 03:37:07 +0000
Message-ID: <108479.c755861973@nixpkgs.nixlore.dev>
In-Reply-To: <108479@nixpkgs.nixlore.dev>
References: <108479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108479#issuecomment-755861973
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, it seems to me that `Xen` is not needed in gnome-boxes. I created an overlay removing xen from buildInputs and it builds without a problem. Also I saw that there is no Xen as dependency in Gnome-boxes [Flatpak](https://gitlab.gnome.org/GNOME/gnome-boxes/-/blob/master/build-aux/flatpak/org.gnome.Boxes.json) neither in its [Debian Package](https://salsa.debian.org/gnome-team/gnome-boxes/-/blob/debian/master/debian/control).

Can confirm here, also I am bit confused too, in my case xen is failing to build for libguestfs which in turn is needed for vagrant, and I did not understand why, from a quick search Debian neither Arch uses xen as a dep in neither of this packages.

> @andersk I found this patch https://lists.ipxe.org/pipermail/ipxe-devel/2020-May/007047.html

Will try.

EDIT: For ref, Gentoo team bug report: https://bugs.gentoo.org/722930 (Already solved)
