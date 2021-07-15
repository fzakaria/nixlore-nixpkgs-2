From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/gopacked/default.nix
Date: Thu, 15 Jul 2021 15:06:48 +0000
Message-ID: <130284.patch.c10dc9a12c1b@nixpkgs.nixlore.dev>
In-Reply-To: <130284@nixpkgs.nixlore.dev>
References: <130284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130284/commits/c10dc9a12c1b1948bf95a63b2af26f1abedfd80c
X-GitHub-Login: foxit64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gopacked/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/gopacked/default.nix b/pkgs/applications/misc/gopacked/default.nix
index bd5e95c1f758..42b886e4c72b 100644
--- a/pkgs/applications/misc/gopacked/default.nix
+++ b/pkgs/applications/misc/gopacked/default.nix
@@ -19,6 +19,6 @@ buildGoModule rec {
     description = "A simple text-based Minecraft modpack manager";
     license = licenses.agpl3;
     homepage = src.meta.homepage;
+    maintainers = with maintainers; [ ];
   };
-
 }
