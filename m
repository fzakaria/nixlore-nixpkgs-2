From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] licenses: add Knuth license
Date: Sun, 18 Jun 2023 17:46:19 +0000
Message-ID: <238456.patch.2cedfd3e51c3@nixpkgs.nixlore.dev>
In-Reply-To: <238456@nixpkgs.nixlore.dev>
References: <238456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238456/commits/2cedfd3e51c3cc15f74959dc1217b9f54f7c05ab
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 227bf6d0a3f4..491c4f39bf22 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -626,6 +626,11 @@ in mkLicense lset) ({
     free = false;
   };
 
+  knuth = {
+    fullName = "Knuth CTAN License";
+    spdxId = "Knuth-CTAN";
+  };
+
   lal12 = {
     spdxId = "LAL-1.2";
     fullName = "Licence Art Libre 1.2";
