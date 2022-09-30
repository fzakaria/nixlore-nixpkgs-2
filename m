From: "Mostly Void" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/jot/default.nix
Date: Fri, 30 Sep 2022 15:51:29 +0000
Message-ID: <193732.patch.57d7a7d809b8@nixpkgs.nixlore.dev>
In-Reply-To: <193732@nixpkgs.nixlore.dev>
References: <193732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193732/commits/57d7a7d809b86bcdb2cbad3752f6da1a203a6784
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/applications/misc/jot/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/jot/default.nix b/pkgs/applications/misc/jot/default.nix
index cc778a77a554..c6552e2d09fa 100644
--- a/pkgs/applications/misc/jot/default.nix
+++ b/pkgs/applications/misc/jot/default.nix
@@ -21,5 +21,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/araekiel/jot";
     license = licenses.mit;
     maintainers = with maintainers; [ dit7ya ];
+    mainProgram = "jt";
   };
 }
