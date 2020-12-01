From: "Elliott Villars" <48104179+elliottvillars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vampire: update license to BSD-3 Clause.
Date: Tue, 01 Dec 2020 02:04:59 +0000
Message-ID: <105528.patch.776e426aa649@nixpkgs.nixlore.dev>
In-Reply-To: <105528@nixpkgs.nixlore.dev>
References: <105528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105528/commits/776e426aa649f7c268c384b25e08baca3a403c44
X-GitHub-Login: elliottvillars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of November 2020, Vampire now uses a modified BSD-3 license.
---
 pkgs/applications/science/logic/vampire/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/logic/vampire/default.nix b/pkgs/applications/science/logic/vampire/default.nix
index dca03823e9ea..030615baa499 100644
--- a/pkgs/applications/science/logic/vampire/default.nix
+++ b/pkgs/applications/science/logic/vampire/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     homepage = "https://vprover.github.io/";
     description = "The Vampire Theorem Prover";
     platforms = platforms.unix;
-    license = licenses.unfree;
+    license = licenses.bsd3;
     maintainers = with maintainers; [ gebner ];
   };
 }
