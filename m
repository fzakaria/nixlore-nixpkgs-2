From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon Desktop Environment: Gala crashes when logging in when using a device with a touchscreen
Date: Tue, 06 Oct 2020 00:54:00 +0000
Message-ID: <99674.c703966733@nixpkgs.nixlore.dev>
In-Reply-To: <99674@nixpkgs.nixlore.dev>
References: <99674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99674#issuecomment-703966733
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was changed from `display` -> `output` https://gitlab.gnome.org/GNOME/mutter/blob/gnome-3-28/src/backends/meta-input-settings.c#L827 https://gitlab.gnome.org/GNOME/mutter/-/merge_requests/133. This was an issue in fedora https://github.com/elementary/gala/issues/517 and I ported the changes to the 3.28 mutter expression https://github.com/NixOS/nixpkgs/blob/release-20.03/pkgs/desktops/gnome-3/core/mutter/3.28.nix#L26. You definitely have those commits, so maybe I missed something or did it incorrectly.
