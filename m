From: "Xinglu Chen" <public@yoctocell.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.licenses: add MIT-0
Date: Thu, 24 Mar 2022 18:56:45 +0000
Message-ID: <165672.patch.e13494d0716b@nixpkgs.nixlore.dev>
In-Reply-To: <165672@nixpkgs.nixlore.dev>
References: <165672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165672/commits/e13494d0716b8599e56c435d8848c71a0f103169
X-GitHub-Login: yoctocell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<https://spdx.org/licenses/MIT-0.html>
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index b9310ef6c5b8..e2d3fb1eb391 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -607,6 +607,11 @@ in mkLicense lset) ({
     fullName = "Enlightenment License (e16)";
   };
 
+  mit0 = {
+    spdxId = "MIT-0";
+    fullName = "MIT No Attribution";
+  };
+
   mpl10 = {
     spdxId = "MPL-1.0";
     fullName = "Mozilla Public License 1.0";
