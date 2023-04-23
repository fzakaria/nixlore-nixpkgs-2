From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-iodine: 2019-11-05 -> 2022-07-28
Date: Sun, 23 Apr 2023 19:10:35 +0000
Message-ID: <227788.rc1174629562@nixpkgs.nixlore.dev>
In-Reply-To: <227788.patch.1fba9f5fed5b@nixpkgs.nixlore.dev>
References: <227788@nixpkgs.nixlore.dev> <227788.patch.1fba9f5fed5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227788#discussion_r1174629562
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkmanager/iodine/default.nix b/pkgs/tools/networking/networkmanager/iodine/default.nix

Looking at the [actual changes](https://gitlab.gnome.org/GNOME/network-manager-iodine/-/compare/2ef0abf089b00a0546f214dde0d45e63f2990b79...8ca3e0dca7d2543622e8d899445a1c348db490f4), libnm-glib support has been removed. Please apply changes like 1947aeb1684e831168d3701efc069e1e24956c55 (sans GTK 4 port, since that [has not been merged yet](https://gitlab.gnome.org/GNOME/network-manager-iodine/-/merge_requests/4) so GNOME support is currently broken).
