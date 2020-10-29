From: "luc65r" <lucas@ransan.tk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.licenses: add sata license
Date: Thu, 29 Oct 2020 20:22:52 +0000
Message-ID: <102099.patch.c643a2da46d1@nixpkgs.nixlore.dev>
In-Reply-To: <102099@nixpkgs.nixlore.dev>
References: <102099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102099/commits/c643a2da46d1aff8f21201a2a5f188d8432cd10a
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index a704a6884c7d..8a20f43e70fa 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -670,6 +670,11 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     fullName = "Ruby License";
   };
 
+  sata = {
+    fullName = "Star And Thank Author License";
+    url = "https://github.com/zTrix/sata-license";
+  };
+
   sendmail = spdx {
     spdxId = "Sendmail";
     fullName = "Sendmail License";
