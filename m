From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add Aladdin Free Public License
Date: Thu, 30 Jun 2022 17:38:14 +0000
Message-ID: <179732.patch.bf0608a64253@nixpkgs.nixlore.dev>
In-Reply-To: <179732@nixpkgs.nixlore.dev>
References: <179732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179732/commits/bf0608a64253ee1b4baec38e0297b4801c59b09d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 4fa6d6abc7a7..873ad1b7bbda 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -55,6 +55,12 @@ in mkLicense lset) ({
     fullName = "GNU Affero General Public License v3.0 or later";
   };
 
+  aladdin = {
+    spdxId = "Aladdin";
+    fullName = "Aladdin Free Public License";
+    free = false;
+  };
+
   amazonsl = {
     fullName = "Amazon Software License";
     url = "https://aws.amazon.com/asl/";
