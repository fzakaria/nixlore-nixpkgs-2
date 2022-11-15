From: "Gabriel Arazas" <foo.dogsquared@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] licenses: add bsd2WithViews
Date: Tue, 15 Nov 2022 04:41:20 +0000
Message-ID: <201280.patch.62b78d1eade0@nixpkgs.nixlore.dev>
In-Reply-To: <201280@nixpkgs.nixlore.dev>
References: <201280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201280/commits/62b78d1eade02c63a8df938ede8b13e3ea581e63
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 09f8be7d725b..612cfba6c730 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -154,6 +154,11 @@ in mkLicense lset) ({
     fullName = "BSD-2-Clause Plus Patent License";
   };
 
+  bsd2WithViews = {
+    spdxId = "BSD-2-Clause-Views";
+    fullName = "BSD 2-Clause with views sentence";
+  };
+
   bsd3 = {
     spdxId = "BSD-3-Clause";
     fullName = ''BSD 3-clause "New" or "Revised" License'';
