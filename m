From: "kfollesdal" <kristoffer.follesdal@bkk.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add databricks
Date: Sat, 29 Aug 2020 20:22:22 +0000
Message-ID: <96638.patch.0f32a05257f5@nixpkgs.nixlore.dev>
In-Reply-To: <96638@nixpkgs.nixlore.dev>
References: <96638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96638/commits/0f32a05257f54ca81f1f7f725d413713f16131f1
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 5cdb43ded6d9..407ad9b7359f 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -436,6 +436,12 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
   };
 
   # Proprietary binaries; free to redistribute without modification.
+  databricks = {
+    fullName = "Databricks Proprietary License";
+    url = "https://pypi.org/project/databricks-connect";
+
+  };
+
   issl = {
     fullName = "Intel Simplified Software License";
     url = "https://software.intel.com/en-us/license/intel-simplified-software-license";
