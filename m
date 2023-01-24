From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add NLPL
Date: Tue, 24 Jan 2023 10:25:25 +0000
Message-ID: <212408.patch.9b7924523595@nixpkgs.nixlore.dev>
In-Reply-To: <212408@nixpkgs.nixlore.dev>
References: <212408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212408/commits/9b7924523595c98b38e1f607b652ba3b16312e54
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 52956e52afa6..34c84db47625 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -709,7 +709,12 @@ in mkLicense lset) ({
 
   ncsa = {
     spdxId = "NCSA";
-    fullName  = "University of Illinois/NCSA Open Source License";
+    fullName = "University of Illinois/NCSA Open Source License";
+  };
+
+  nlpl = {
+    spdxId = "NLPL";
+    fullName = "No Limit Public License";
   };
 
   nposl3 = {
