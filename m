From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: Add apsl10
Date: Thu, 29 Sep 2022 17:20:40 +0000
Message-ID: <193551.patch.1e4c40896e25@nixpkgs.nixlore.dev>
In-Reply-To: <193551@nixpkgs.nixlore.dev>
References: <193551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193551/commits/1e4c40896e25826838109ea7ffac54ea45ae15e9
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1408eda523d4..6e5d9e764f72 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -78,6 +78,12 @@ in mkLicense lset) ({
     url = "https://aomedia.org/license/patent-license/";
   };
 
+  apsl10 = {
+    spdxId = "APSL-1.0";
+    fullName = "Apple Public Source License 1.0";
+    url = "https://web.archive.org/web/20040701000000*/http://www.opensource.apple.com/apsl/1.0.txt";
+  };
+
   apsl20 = {
     spdxId = "APSL-2.0";
     fullName = "Apple Public Source License 2.0";
