From: "Solene Rapenne" <solene.rapenne@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] kakoune: add srapenne as maintainer
Date: Tue, 04 Oct 2022 20:41:25 +0000
Message-ID: <194484.patch.a68a20c73a0e@nixpkgs.nixlore.dev>
In-Reply-To: <194484@nixpkgs.nixlore.dev>
References: <194484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194484/commits/a68a20c73a0e2bf8a9f851a5948ce5fa0c2bf278
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/kakoune/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/kakoune/default.nix b/pkgs/applications/editors/kakoune/default.nix
index 9beab9fa4bea..26788ddb0677 100644
--- a/pkgs/applications/editors/kakoune/default.nix
+++ b/pkgs/applications/editors/kakoune/default.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     description = "A vim inspired text editor";
     license = licenses.publicDomain;
     mainProgram = "kak";
-    maintainers = with maintainers; [ vrthra ];
+    maintainers = with maintainers; [ vrthra srapenne ];
     platforms = platforms.unix;
   };
 }
