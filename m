From: "aditya" <bluenerd@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] microsoft-edge: 115.0.1851.0 -> 116.0.1938.10
Date: Tue, 11 Jul 2023 17:55:55 +0000
Message-ID: <242891.patch.4b8f77a914c7@nixpkgs.nixlore.dev>
In-Reply-To: <242891@nixpkgs.nixlore.dev>
References: <242891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242891/commits/4b8f77a914c7e19a537fa369f6aa739ed7990063
X-GitHub-Login: akr2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 9cfebb35f451..aa9cafd96490 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -13,8 +13,8 @@
   };
   dev = import ./browser.nix {
     channel = "dev";
-    version = "115.0.1851.0";
+    version = "116.0.1938.10";
     revision = "1";
-    sha256 = "sha256-PmfMe+B/JtvPhBGhQBUgoWjhKokTwCdG9y+GYl0VCMk=";
+    sha256 = "sha256-3505da2e65fc02d2c458f924cc003dd177e615f970ba5c55447b4827e9f10a4e";
   };
 }
