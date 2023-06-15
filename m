From: "ners" <ners@gmx.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] licenses: add BSD-3-Clause-Clear
Date: Thu, 15 Jun 2023 12:36:27 +0000
Message-ID: <237921.patch.c76cef664cd7@nixpkgs.nixlore.dev>
In-Reply-To: <237921@nixpkgs.nixlore.dev>
References: <237921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237921/commits/c76cef664cd73e8b3a20d94a5709d6f7d2cb9bbb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87f785ce085a09b6c42c518956d47f5b730d2666)
---
 lib/licenses.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 612cfba6c730..dbd70b6ed2c0 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -164,6 +164,11 @@ in mkLicense lset) ({
     fullName = ''BSD 3-clause "New" or "Revised" License'';
   };
 
+  bsd3Clear = {
+    spdxId = "BSD-3-Clause-Clear";
+    fullName = "BSD 3-Clause Clear License";
+  };
+
   bsdOriginal = {
     spdxId = "BSD-4-Clause";
     fullName = ''BSD 4-clause "Original" or "Old" License'';
