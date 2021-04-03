From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Sat, 03 Apr 2021 09:50:07 +0000
Message-ID: <118232.c812842318@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#issuecomment-812842318
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the notice. The current approach is to package *all* of them in a hit-or-miss style (`pkgs.gnome36Extensions` and `pkgs.gnome38Extensions`), and then have a curated `pkgs.gnomeExtensions` that contains all the required patches and curation to make it work well. `pkgs.gnomeExtensions` will also be in version sync with the current `gnome-shell` version.
