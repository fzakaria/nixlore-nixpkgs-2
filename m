From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add mulan-psl2
Date: Tue, 20 Jun 2023 12:42:43 +0000
Message-ID: <238752.patch.04c2bfd9055d@nixpkgs.nixlore.dev>
In-Reply-To: <238752@nixpkgs.nixlore.dev>
References: <238752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238752/commits/04c2bfd9055d6384233493de71969a76ef4c6dd9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74da3d736ca748c479db1c38c149843fa398fa49)
---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index fae5a619c3f0..e63bfbc7d9db 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -752,6 +752,12 @@ in mkLicense lset) ({
     fullName = "Microsoft Public License";
   };
 
+  mulan-psl2 = {
+    spdxId = "MulanPSL-2.0";
+    fullName = "Mulan Permissive Software License, Version 2";
+    url = "https://license.coscl.org.cn/MulanPSL2";
+  };
+
   nasa13 = {
     spdxId = "NASA-1.3";
     fullName = "NASA Open Source Agreement 1.3";
