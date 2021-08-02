From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: gtk3-x11 is built without X11 support
Date: Mon, 02 Aug 2021 23:16:09 +0000
Message-ID: <132259.c891394592@nixpkgs.nixlore.dev>
In-Reply-To: <132259@nixpkgs.nixlore.dev>
References: <132259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132259#issuecomment-891394592
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was disabled in 3.24.9 by commit https://gitlab.gnome.org/GNOME/gtk/-/commit/9109efb19e4bc92a81ad972f938856c6d6bf01f8, without much explanation.

But that commit never landed into master and GTK 4.x does build with X11 support as I understand (https://gitlab.gnome.org/GNOME/gtk/-/blob/master/meson.build#L96-124 and https://gitlab.gnome.org/GNOME/gtk/-/blob/master/meson_options.txt#L3-6).
