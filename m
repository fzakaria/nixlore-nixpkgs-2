From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/15] lib.licenses: add afl11, agpl2Only, bsd2FreeBSD
Date: Thu, 06 Oct 2022 12:36:36 +0000
Message-ID: <194749.patch.71bf28fbc396@nixpkgs.nixlore.dev>
In-Reply-To: <194749@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749/commits/71bf28fbc3960648ed3e194ef4bc942231c33d46
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 054726337783..da62a5cc6332 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -30,6 +30,11 @@ in mkLicense lset) ({
     fullName = "Abstyles License";
   };
 
+  afl11 = {
+    spdxId = "AFL-1.1";
+    fullName = "Academic Free License v1.1";
+  };
+
   afl20 = {
     spdxId = "AFL-2.0";
     fullName = "Academic Free License v2.0";
@@ -45,6 +50,11 @@ in mkLicense lset) ({
     fullName = "Academic Free License v3.0";
   };
 
+  agpl2Only = {
+    spdxId = "AGPL-2.0-only";
+    fullName = "GNU Affero General Public License v2.0 only";
+  };
+
   agpl3Only = {
     spdxId = "AGPL-3.0-only";
     fullName = "GNU Affero General Public License v3.0 only";
@@ -143,6 +153,11 @@ in mkLicense lset) ({
     fullName = "BSD-2-Clause Plus Patent License";
   };
 
+  bsd2FreeBSD = {
+    spdxId = "BSD-2-Clause-FreeBSD";
+    fullName = "BSD-2-Clause FreeBSD License";
+  };
+
   bsd3 = {
     spdxId = "BSD-3-Clause";
     fullName = ''BSD 3-clause "New" or "Revised" License'';
