From: "Benno Bielmeier" <32938211+bbenno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nextcloud: 21.0.2 -> 21.0.3
Date: Mon, 12 Jul 2021 21:31:27 +0000
Message-ID: <130050.patch.6856ce6a4ae9@nixpkgs.nixlore.dev>
In-Reply-To: <130050@nixpkgs.nixlore.dev>
References: <130050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130050/commits/6856ce6a4ae9048d219532a0a3ab17aada7e25f2
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 765c1b314412b5073818c8b981117325da46a865)
---
 pkgs/servers/nextcloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/nextcloud/default.nix b/pkgs/servers/nextcloud/default.nix
index 3f2b1798a2cb..3d32549e3141 100644
--- a/pkgs/servers/nextcloud/default.nix
+++ b/pkgs/servers/nextcloud/default.nix
@@ -60,8 +60,8 @@ in {
   };
 
   nextcloud21 = generic {
-    version = "21.0.2";
-    sha256 = "5e5b38109a3485db5fd2d248f24478eabe6c0790ec10b030acbbee207d5511fe";
+    version = "21.0.3";
+    sha256 = "8adcd175c7a70c33332586fa9ce36d03ba02d1df5d4c334d1210201d3fb953ee";
   };
   # tip: get she sha with:
   # curl 'https://download.nextcloud.com/server/releases/nextcloud-${version}.tar.bz2.sha256'
