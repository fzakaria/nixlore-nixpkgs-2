From: "Lenz Weber" <lenz.weber@mayflower.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] fixup
Date: Fri, 01 Apr 2022 12:30:03 +0000
Message-ID: <166813.patch.fc5e556d67aa@nixpkgs.nixlore.dev>
In-Reply-To: <166813@nixpkgs.nixlore.dev>
References: <166813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166813/commits/fc5e556d67aa0c7952217c6f8e76a67c5e7f3ccb
X-GitHub-Login: phryneas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/replay-io/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index 8fae23710df1..78228affcda3 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -89,7 +89,7 @@ in rec {
       runHook postInstall
     '';
 
-    meta = {
+    meta = with lib; {
       description =
         "Event-driven I/O framework for the V8 JavaScript engine, patched for replay";
       homepage = "https://github.com/RecordReplay/node";
