From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_43_=E2=86=92_44?=
Date: Thu, 23 Mar 2023 21:35:22 +0000
Message-ID: <218143.rc1146892753@nixpkgs.nixlore.dev>
In-Reply-To: <218143.rc1145649794@nixpkgs.nixlore.dev>
References: <218143@nixpkgs.nixlore.dev> <218143.rc1145649794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218143#discussion_r1146892753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/default.nix

Looks like GTK will just ignore it if the module is not present so it should be fine.
