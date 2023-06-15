From: "Emily Trau" <emily@downunderctf.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add Fair Source License v0.9
Date: Thu, 15 Jun 2023 09:57:44 +0000
Message-ID: <237895.patch.f8eadce2780e@nixpkgs.nixlore.dev>
In-Reply-To: <237895@nixpkgs.nixlore.dev>
References: <237895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237895/commits/f8eadce2780e6503e9bfd17f4e784f4dacb0cefd
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 1d2565fba6c0..ea56905da8dc 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -615,6 +615,13 @@ in mkLicense lset) ({
     free = true;
   };
 
+  fairsource09 = {
+    fullName = "Fair Source License, version 0.9";
+    url = "https://fair.io/v0.9.txt";
+    free = false;
+    redistributable = true;
+  };
+
   issl = {
     fullName = "Intel Simplified Software License";
     url = "https://software.intel.com/en-us/license/intel-simplified-software-license";
