From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] yubioath-flutter: update vendorHashes
Date: Thu, 12 Jan 2023 01:43:27 +0000
Message-ID: <210287.patch.6379f19195ca@nixpkgs.nixlore.dev>
In-Reply-To: <210287@nixpkgs.nixlore.dev>
References: <210287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210287/commits/6379f19195caecbb3bcf1470852f005eb43cac32
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/yubioath-flutter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
index 6b58dd1caf5d..ccc33d1264e7 100644
--- a/pkgs/applications/misc/yubioath-flutter/default.nix
+++ b/pkgs/applications/misc/yubioath-flutter/default.nix
@@ -9,8 +9,8 @@
 }:
 let
   vendorHashes = {
-    x86_64-linux = "sha256-BwhWA8N0S55XkljDKPNkDhsj0QSpmJJ5MwEnrPjymS8=";
-    aarch64-linux = "sha256-T1aGz3+2Sls+rkUVDUo39Ky2igg+dxGSUaf3qpV7ovQ=";
+    x86_64-linux = "sha256-lWqurGw50wLLmeE8yyre7+2zNDQBc7ZokqDHlIeNjo8=";
+    aarch64-linux = "sha256-GUkE267PMM/PjmL4/csJfbZDpbfcN3pQEG3mF2I1bSQ=";
   };
 in
 flutter.mkFlutterApp rec {
