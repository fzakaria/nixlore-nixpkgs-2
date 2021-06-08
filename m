From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 08 Jun 2021 13:13:47 +0000
Message-ID: <126208.patch.90396777fb56@nixpkgs.nixlore.dev>
In-Reply-To: <126208@nixpkgs.nixlore.dev>
References: <126208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126208/commits/90396777fb56945395da2302df297ad7758f9a33
X-GitHub-Login: 90-008
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/helix/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/helix/default.nix b/pkgs/applications/editors/helix/default.nix
index e3b95db5b488..a36ff1cde464 100644
--- a/pkgs/applications/editors/helix/default.nix
+++ b/pkgs/applications/editors/helix/default.nix
@@ -1,4 +1,5 @@
 { fetchFromGitHub, lib, rustPlatform }:
+
 rustPlatform.buildRustPackage rec {
   pname = "helix";
   version = "0.3.0";
@@ -20,6 +21,5 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://helix-editor.com";
     license = licenses.mpl20;
     maintainers = with maintainers; [ yusdacra ];
-    platforms = platforms.unix;
   };
 }
