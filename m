From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lib/tests/misc.nix: Add headers
Date: Wed, 23 Nov 2022 13:15:16 +0000
Message-ID: <202517.patch.375075428ee5@nixpkgs.nixlore.dev>
In-Reply-To: <202517@nixpkgs.nixlore.dev>
References: <202517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202517/commits/375075428ee58e96124961745405cd3dd9cf99d7
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index b0f2388b75c4..6f8072d60648 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -1708,6 +1708,7 @@ runTests {
     };
   };
 
+  # type .description
 
   testTypeDescriptionInt = {
     expr = (with types; int).description;
