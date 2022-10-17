From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib.licenses: add lal12 and lal13
Date: Mon, 17 Oct 2022 10:49:14 +0000
Message-ID: <196397.patch.f7adcd674cf5@nixpkgs.nixlore.dev>
In-Reply-To: <196397@nixpkgs.nixlore.dev>
References: <196397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196397/commits/f7adcd674cf543938ee31f8cd1dcdccd4080841f
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 054726337783..6cae6219adbb 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -548,6 +548,16 @@ in mkLicense lset) ({
     free = false;
   };
 
+  lal12 = {
+    spdxId = "LAL-1.2";
+    fullName = "Licence Art Libre 1.2";
+  };
+
+  lal13 = {
+    spdxId = "LAL-1.3";
+    fullName = "Licence Art Libre 1.3";
+  };
+
   lgpl2Only = {
     spdxId = "LGPL-2.0-only";
     fullName = "GNU Library General Public License v2 only";
