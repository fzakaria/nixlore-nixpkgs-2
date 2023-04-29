From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_mutter,_gnome-shell:_44.0_=E2=86=92_44.1?=
Date: Sat, 29 Apr 2023 13:38:05 +0000
Message-ID: <228836.rc1181080310@nixpkgs.nixlore.dev>
In-Reply-To: <228836.patch.dd8ce56038f9@nixpkgs.nixlore.dev>
References: <228836@nixpkgs.nixlore.dev> <228836.patch.dd8ce56038f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228836#discussion_r1181080310
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/mutter/default.nix b/pkgs/desktops/gnome/core/mutter/default.nix

Looks like it now explicitly depends on `wayland-cursor` (from `wayland` package).
