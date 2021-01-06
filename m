From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xen fails to build on unstable
Date: Wed, 06 Jan 2021 22:56:56 +0000
Message-ID: <108479.c755766896@nixpkgs.nixlore.dev>
In-Reply-To: <108479@nixpkgs.nixlore.dev>
References: <108479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108479#issuecomment-755766896
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems to me that `Xen` is not needed in gnome-boxes. I created an overlay removing xen from buildInputs and it builds without a problem. Also I saw that there is no Xen as dependency in Gnome-boxes [Flatpak](https://gitlab.gnome.org/GNOME/gnome-boxes/-/blob/master/build-aux/flatpak/org.gnome.Boxes.json) neither in its [Debian Package](https://salsa.debian.org/gnome-team/gnome-boxes/-/blob/debian/master/debian/control).
