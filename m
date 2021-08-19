From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Update pkgs/development/tools/dyff/default.nix
Date: Thu, 19 Aug 2021 08:16:51 +0000
Message-ID: <134772.patch.9fbca1f8ce96@nixpkgs.nixlore.dev>
In-Reply-To: <134772@nixpkgs.nixlore.dev>
References: <134772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134772/commits/9fbca1f8ce96af5f3cce1d914482034b7a16d122
X-GitHub-Login: edlimerkaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/dyff/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/dyff/default.nix b/pkgs/development/tools/dyff/default.nix
index 5d0a21c825ec..85fb533e227b 100644
--- a/pkgs/development/tools/dyff/default.nix
+++ b/pkgs/development/tools/dyff/default.nix
@@ -13,7 +13,11 @@ buildGoModule rec {
 
   vendorSha256 = "12mirnw229x5jkzda0c45vnjnv7fjvzf0rm3fcy5f3wza6hkx6q7";
 
-  subPackages = [ "cmd/dyff" "pkg/dyff" "internal/cmd" ];
+  subPackages = [
+    "cmd/dyff"
+    "pkg/dyff"
+    "internal/cmd"
+  ];
 
   meta = with lib; {
     description = "A diff tool for YAML files, and sometimes JSON";
