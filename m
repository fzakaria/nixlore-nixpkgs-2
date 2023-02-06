From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/licenses: add ecl20
Date: Mon, 06 Feb 2023 12:51:25 +0000
Message-ID: <214930.patch.acb812207f18@nixpkgs.nixlore.dev>
In-Reply-To: <214930@nixpkgs.nixlore.dev>
References: <214930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214930/commits/acb812207f184cfd3fe79a1730b6fbe92e2077b7
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 79303964e9dc..0c4d9d8bc9e1 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -343,6 +343,13 @@ in mkLicense lset) ({
     free = false;
   };
 
+  ecl20 = {
+    fullName = "Educational Community License, Version 2.0";
+    url = "https://opensource.org/licenses/ECL-2.0";
+    shortName = "ECL 2.0";
+    spdxId = "ECL-2.0";
+  };
+
   efl10 = {
     spdxId = "EFL-1.0";
     fullName = "Eiffel Forum License v1.0";
