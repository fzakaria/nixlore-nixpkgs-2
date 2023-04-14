From: "COLAMAroro" <github@rondier.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] licenses: add CC-BY-NC-ND-4.0
Date: Fri, 14 Apr 2023 08:56:05 +0000
Message-ID: <226128.patch.4d40cb6a965c@nixpkgs.nixlore.dev>
In-Reply-To: <226128@nixpkgs.nixlore.dev>
References: <226128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226128/commits/4d40cb6a965c23d012bae582cac804b2a86607ec
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 873056d2fa5e..22560166a91b 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -230,6 +230,12 @@ in mkLicense lset) ({
     free = false;
   };
 
+  cc-by-nc-nd-40 = {
+    spdxId = "CC-BY-NC-ND-4.0";
+    fullName = "Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International";
+    free = false;
+  };
+
   cc-by-nc-sa-20 = {
     spdxId = "CC-BY-NC-SA-2.0";
     fullName = "Creative Commons Attribution Non Commercial Share Alike 2.0";
