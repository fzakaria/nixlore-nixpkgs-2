From: =?utf-8?q?Christina_S=C3=B8rensen?= <christina@cafkafk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] girouette: add cafkafk as maintainer
Date: Tue, 03 Oct 2023 06:27:58 +0000
Message-ID: <258735.patch.d80af446533c@nixpkgs.nixlore.dev>
In-Reply-To: <258735@nixpkgs.nixlore.dev>
References: <258735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258735/commits/d80af446533c317e0cc3785847c58a20a7ef3c12
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Christina Sørensen <christina@cafkafk.com>
---
 pkgs/by-name/gi/girouette/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/girouette/package.nix b/pkgs/by-name/gi/girouette/package.nix
index 8cfd7dbf8ae1..2c2a733c3117 100644
--- a/pkgs/by-name/gi/girouette/package.nix
+++ b/pkgs/by-name/gi/girouette/package.nix
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/gourlaysama/girouette";
     changelog = "https://github.com/gourlaysama/girouette/blob/${src.rev}/CHANGELOG.md";
     license = with licenses; [ asl20 mit ];
-    maintainers = with maintainers; [ linuxissuper ];
+    maintainers = with maintainers; [ linuxissuper cafkafk ];
     mainProgram = "girouette";
   };
 }
