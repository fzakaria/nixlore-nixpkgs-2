From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ibus: Do not force ibus input method module on GTK
Date: Sat, 15 Jul 2023 04:28:39 +0000
Message-ID: <201815.r1531268693@nixpkgs.nixlore.dev>
In-Reply-To: <201815@nixpkgs.nixlore.dev>
References: <201815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201815#pullrequestreview-1531268693
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I must have misremembered. The [autodetection code is in GSD](https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/blob/master/plugins/xsettings/gsd-xsettings-manager.c#L1336) meaning this only applies to GNOME sessions. Has this been tested outside of GNOME? Or should this be limited to only when GNOME is enabled?
