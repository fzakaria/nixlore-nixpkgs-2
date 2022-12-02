From: "Geoffrey Huntley" <ghuntley@ghuntley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vector: 0.25.1 -> 0.25.2
Date: Fri, 02 Dec 2022 15:19:10 +0000
Message-ID: <204127.patch.4183b69c0f90@nixpkgs.nixlore.dev>
In-Reply-To: <204127@nixpkgs.nixlore.dev>
References: <204127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204127/commits/4183b69c0f903fbb40a09445511c09acbae5f0f5
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/vector/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
index af53417640ff..03e7a57b3023 100644
--- a/pkgs/tools/misc/vector/default.nix
+++ b/pkgs/tools/misc/vector/default.nix
@@ -32,7 +32,7 @@
 
 let
   pname = "vector";
-  version = "0.25.1";
+  version = "0.25.2";
 in
 rustPlatform.buildRustPackage {
   inherit pname version;
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage {
 
   meta = with lib; {
     description = "A high-performance logs, metrics, and events router";
-    homepage = "https://github.com/timberio/vector";
+    homepage = "https://github.com/vectordotdev/vector";
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ thoughtpolice happysalada ];
     platforms = with platforms; all;
