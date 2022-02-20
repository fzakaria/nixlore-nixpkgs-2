From: "Vikram Narayanan" <vikram186@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] license: Add Volatility Software License
Date: Sun, 20 Feb 2022 22:00:23 +0000
Message-ID: <161118.patch.229c47beee23@nixpkgs.nixlore.dev>
In-Reply-To: <161118@nixpkgs.nixlore.dev>
References: <161118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161118/commits/229c47beee23d361d6266f64b2fdef30cfecf1c5
X-GitHub-Login: arkivm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b9310ef6c5b8..6bdb335fbe16 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -850,6 +850,11 @@ in mkLicense lset) ({
     free = false;
   };
 
+  vol-sl = {
+    fullName = "Volatility Software License, Version 1.0";
+    url = "https://www.volatilityfoundation.org/license/vsl-v1.0";
+  };
+
   vsl10 = {
     spdxId = "VSL-1.0";
     fullName = "Vovida Software License v1.0";
