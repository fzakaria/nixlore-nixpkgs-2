From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] licenses: add angle
Date: Tue, 15 Dec 2020 18:40:11 +0000
Message-ID: <106976.patch.ea044b59772b@nixpkgs.nixlore.dev>
In-Reply-To: <106976@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976/commits/ea044b59772b86b826d1daed0aea895de909ae99
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 6e7cd62515c1..216edd45e665 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -55,6 +55,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     free = false;
   };
 
+  angle = {
+    fullName = "ANGLE";
+    url = "https://github.com/google/angle/blob/master/LICENSE";
+  };
+
   apsl20 = spdx {
     spdxId = "APSL-2.0";
     fullName = "Apple Public Source License 2.0";
