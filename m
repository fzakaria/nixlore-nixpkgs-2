From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib.getLicenseFromSpdxId: improve documentation
Date: Fri, 10 Dec 2021 05:40:18 +0000
Message-ID: <149990.patch.319736f69f10@nixpkgs.nixlore.dev>
In-Reply-To: <149990@nixpkgs.nixlore.dev>
References: <149990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149990/commits/319736f69f10f920cec25b2b72a1aa9f6038f2a5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/meta.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/meta.nix b/lib/meta.nix
index 8fa93d40d595..8e13c048a68c 100644
--- a/lib/meta.nix
+++ b/lib/meta.nix
@@ -287,10 +287,10 @@ rec {
     all (elem: !platformMatch platform elem) (pkg.meta.badPlatforms or []);
 
   /**
-    Get the corresponding attribute in lib.licenses
-    from the SPDX ID.
-    For SPDX IDs, see
-    https://spdx.org/licenses
+    Get the corresponding attribute in lib.licenses from the SPDX ID
+    or warn and fallback to `{ shortName = <license string>; }`.
+
+    For SPDX IDs, see https://spdx.org/licenses
 
     # Type
 
