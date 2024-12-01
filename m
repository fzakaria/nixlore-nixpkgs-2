From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Calamares Installer: Network setup and keyboard layout
Date: Sun, 01 Dec 2024 16:43:45 +0000
Message-ID: <172134.c2509986379@nixpkgs.nixlore.dev>
In-Reply-To: <172134@nixpkgs.nixlore.dev>
References: <172134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172134#issuecomment-2509986379
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's been some progress on this upstream, specifically around KDE: https://github.com/calamares/calamares/commit/cde6acd2249cf1f9f545571f4be57275a68fdff8. As for GNOME, right now we're using a custom patch to set keyboard layout correctly but ideally we could also use localed/locale1 once GNOME supports it (relevant issue: https://gitlab.gnome.org/GNOME/gnome-shell/-/issues/7761)
