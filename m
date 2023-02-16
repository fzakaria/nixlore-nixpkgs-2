From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netplan: add missing libs
Date: Thu, 16 Feb 2023 00:11:54 +0000
Message-ID: <216558.patch.331cc62f6546@nixpkgs.nixlore.dev>
In-Reply-To: <216558@nixpkgs.nixlore.dev>
References: <216558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216558/commits/331cc62f6546e33e786198cf187e8b755a10fe20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/netplan/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/netplan/default.nix b/pkgs/tools/admin/netplan/default.nix
index cd82956b3c45..e4acc77b0bd7 100644
--- a/pkgs/tools/admin/netplan/default.nix
+++ b/pkgs/tools/admin/netplan/default.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     systemd
     glib
     libyaml
-    (python3.withPackages (p: with p; [ pyyaml netifaces ]))
+    (python3.withPackages (p: with p; [ pyyaml netifaces dbus-python rich ]))
     libuuid
     bash-completion
   ];
