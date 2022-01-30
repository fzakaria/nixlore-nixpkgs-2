From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: rename to gnome-secrets, 5.1 -> 6.1
Date: Sun, 30 Jan 2022 03:32:30 +0000
Message-ID: <157314.c1025060356@nixpkgs.nixlore.dev>
In-Reply-To: <157314@nixpkgs.nixlore.dev>
References: <157314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157314#issuecomment-1025060356
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please remove `libhandy` from args and buildInputs, and try to use `wrapGAppsHook4` if possible (maybe `substituteInPlace meson_post_install.py --replace "gtk-update-icon-cache" "gtk4-update-icon-cache"` and submit a upstream merge request if necessary).

It will be even nicer to fix the double wrapping :-)
