From: "Elias Probst" <mail@eliasprobst.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] lib.licenses.nlpl: init
Date: Sun, 27 Jun 2021 21:29:15 +0000
Message-ID: <128462.patch.6c53a8531e81@nixpkgs.nixlore.dev>
In-Reply-To: <128462@nixpkgs.nixlore.dev>
References: <128462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128462/commits/6c53a8531e8119ef3f6922c042820557d95422ff
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index bde2aaca2ee5..b1342c12a8a8 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -613,6 +613,11 @@ in mkLicense lset) ({
     fullName  = "University of Illinois/NCSA Open Source License";
   };
 
+  nlpl = {
+    spdxId = "NLPL";
+    fullName = "No Limit Public License";
+  };
+
   nposl3 = {
     spdxId = "NPOSL-3.0";
     fullName = "Non-Profit Open Software License 3.0";
