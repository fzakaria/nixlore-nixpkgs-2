From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses.cc-by-nd-30: Specify redistributable = true
Date: Sat, 26 Nov 2022 19:28:32 +0000
Message-ID: <203109.patch.52c16fff7e1b@nixpkgs.nixlore.dev>
In-Reply-To: <203109@nixpkgs.nixlore.dev>
References: <203109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203109/commits/52c16fff7e1b71b18da29ba670ee92ddd2d14564
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This license permits redistribution of the unmodified work.
As CC licenses, except CC0, is not suitable for software licensing
and is mainly used to license data such as fonts and themes,
they usually won't be patched or linked,
and the outputs thus contain unmodified and redistributable copies of the source materials.
---
 lib/licenses.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 612cfba6c730..b78973b69067 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -250,6 +250,13 @@ in mkLicense lset) ({
     spdxId = "CC-BY-ND-3.0";
     fullName = "Creative Commons Attribution-No Derivative Works v3.00";
     free = false;
+
+    # This license permits redistribution of the unmodified work.
+    # As CC licenses, except CC0, is not suitable for software licensing
+    # and is mainly used to license data such as fonts and themes,
+    # they usually won't be patched or linked,
+    # and the outputs thus contain unmodified and redistributable copies of the source materials.
+    redistributable = true;
   };
 
   cc-by-sa-25 = {
