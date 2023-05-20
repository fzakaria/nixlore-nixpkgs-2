From: "Infinitive Witch" <infinitivewitch@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] komikku: 1.20.0 -> 1.21.1
Date: Sat, 20 May 2023 17:12:35 +0000
Message-ID: <233052.patch.828244022d5c@nixpkgs.nixlore.dev>
In-Reply-To: <233052@nixpkgs.nixlore.dev>
References: <233052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233052/commits/828244022d5c8ea56facb3bb482faac68b200ca8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Infinitive Witch <infinitivewitch@disroot.org>
---
 pkgs/applications/graphics/komikku/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/komikku/default.nix b/pkgs/applications/graphics/komikku/default.nix
index 1c3b040944be..8676883628c4 100644
--- a/pkgs/applications/graphics/komikku/default.nix
+++ b/pkgs/applications/graphics/komikku/default.nix
@@ -19,7 +19,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "komikku";
-  version = "1.20.0";
+  version = "1.21.1";
 
   format = "other";
 
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "valos";
     repo = "Komikku";
     rev = "v${version}";
-    hash = "sha256-gBnpps++dwcXCLSVjtK3nMJMcJ43vKeNzgCWEt1kn7g=";
+    hash = "sha256-1VqV0tTI8XVwGJhaGWEdSxtWDhQFmrsncvhC4ftJ7Jg=";
   };
 
   nativeBuildInputs = [
