From: "Max Niederman" <max@maxniederman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ttyper: add maintainer max-niederman
Date: Sun, 19 Dec 2021 05:28:03 +0000
Message-ID: <151270.patch.f9c6fd377946@nixpkgs.nixlore.dev>
In-Reply-To: <151270@nixpkgs.nixlore.dev>
References: <151270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151270/commits/f9c6fd3779468cd31ad1a696d4f9dda2630e5ee9
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

max-niederman is the owner of the ttyper project and has updated the
package in the past.
---
 pkgs/applications/misc/ttyper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/ttyper/default.nix b/pkgs/applications/misc/ttyper/default.nix
index 4e927fa0698a..d2bed3dce0a2 100644
--- a/pkgs/applications/misc/ttyper/default.nix
+++ b/pkgs/applications/misc/ttyper/default.nix
@@ -17,6 +17,6 @@ rustPlatform.buildRustPackage rec {
     description = "Terminal-based typing test";
     homepage = "https://github.com/max-niederman/ttyper";
     license = licenses.mit;
-    maintainers = with maintainers; [ figsoda ];
+    maintainers = with maintainers; [ figsoda max-niederman ];
   };
 }
