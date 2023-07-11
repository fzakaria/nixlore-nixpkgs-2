From: "aditya" <bluenerd@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] microsoft-edge: 113.0.1774.50 -> 114.0.1823.79
Date: Tue, 11 Jul 2023 17:55:53 +0000
Message-ID: <242891.patch.69108ca210a1@nixpkgs.nixlore.dev>
In-Reply-To: <242891@nixpkgs.nixlore.dev>
References: <242891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242891/commits/69108ca210a194f0f77950ea931372ef043a1781
X-GitHub-Login: akr2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/default.nix b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
index 16b7bb061fee..39414483e2fc 100644
--- a/pkgs/applications/networking/browsers/microsoft-edge/default.nix
+++ b/pkgs/applications/networking/browsers/microsoft-edge/default.nix
@@ -1,9 +1,9 @@
 {
   stable = import ./browser.nix {
     channel = "stable";
-    version = "113.0.1774.50";
+    version = "114.0.1823.79";
     revision = "1";
-    sha256 = "sha256-5QKIVh/y3CBPlWUbrudvC2NHfJGB5nGsu/4tUfCOCYM=";
+    sha256 = "sha256-17212c206c060f35f6dac70a77c2faeeec398a9a8dd5ef42ac2faa0024416518";
   };
   beta = import ./browser.nix {
     channel = "beta";
