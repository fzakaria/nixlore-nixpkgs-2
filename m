From: "Xuanwo" <github@xuanwo.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vector: Update meta to latest
Date: Sun, 02 Apr 2023 01:24:46 +0000
Message-ID: <224300.patch.4bf2224a421c@nixpkgs.nixlore.dev>
In-Reply-To: <224300@nixpkgs.nixlore.dev>
References: <224300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224300/commits/4bf2224a421c47b0a26e53fccb5451b0ed6c6f43
X-GitHub-Login: Xuanwo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index 53b50f01c1e8..102a44d803da 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -118,9 +118,9 @@ rustPlatform.buildRustPackage {
   };
 
   meta = with lib; {
-    description = "A high-performance logs, metrics, and events router";
-    homepage = "https://github.com/timberio/vector";
-    license = with licenses; [ asl20 ];
+    description = "A high-performance observability data pipeline.";
+    homepage = "https://github.com/vectordotdev/vector";
+    license = licenses.mpl20;
     maintainers = with maintainers; [ thoughtpolice happysalada ];
     platforms = with platforms; all;
   };
