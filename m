From: "Astro" <astro@spaceboyz.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add mulan-psl2
Date: Fri, 16 Jun 2023 01:00:00 +0000
Message-ID: <238022.patch.74da3d736ca7@nixpkgs.nixlore.dev>
In-Reply-To: <238022@nixpkgs.nixlore.dev>
References: <238022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238022/commits/74da3d736ca748c479db1c38c149843fa398fa49
X-GitHub-Login: astro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index c91eca9278ed..b128f6b6069a 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -809,6 +809,12 @@ in mkLicense lset) ({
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
