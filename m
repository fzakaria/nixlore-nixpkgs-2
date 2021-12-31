From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gtk settings not respected in plasma wayland session
Date: Fri, 31 Dec 2021 12:28:54 +0000
Message-ID: <152914.c1003365007@nixpkgs.nixlore.dev>
In-Reply-To: <152914@nixpkgs.nixlore.dev>
References: <152914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152914#issuecomment-1003365007
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EasyEffects is a libadwaita-based app, which only supports Adwaita theme. See https://gitlab.gnome.org/GNOME/libadwaita/-/issues/215 for more details. The workaround is using `GTK_THEME` environment variable.
