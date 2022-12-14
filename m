From: "Adam Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lxd: add adamcstephens as maintainer
Date: Wed, 14 Dec 2022 04:29:56 +0000
Message-ID: <206016.patch.6a4907088d56@nixpkgs.nixlore.dev>
In-Reply-To: <206016@nixpkgs.nixlore.dev>
References: <206016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206016/commits/6a4907088d561f839d3fc23a8378074e9e89a229
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/lxd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/lxd/default.nix b/pkgs/applications/virtualization/lxd/default.nix
index 348760fb3e88..2265e4880415 100644
--- a/pkgs/applications/virtualization/lxd/default.nix
+++ b/pkgs/applications/virtualization/lxd/default.nix
@@ -104,7 +104,7 @@ buildGoModule rec {
     homepage = "https://linuxcontainers.org/lxd/";
     changelog = "https://github.com/lxc/lxd/releases/tag/lxd-${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ marsam ];
+    maintainers = with maintainers; [ marsam adamcstephens ];
     platforms = platforms.linux;
   };
 }
