From: =?utf-8?q?Bastien_Rivi=C3=A8re?= <babathriviere@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] clojure-lsp: update maintainers list
Date: Wed, 23 Jun 2021 10:44:57 +0000
Message-ID: <127882.patch.b19285d9f6ee@nixpkgs.nixlore.dev>
In-Reply-To: <127882@nixpkgs.nixlore.dev>
References: <127882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127882/commits/b19285d9f6eeef872ccb91ab5a01e9a2451367e1
X-GitHub-Login: babariviere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/tools/misc/clojure-lsp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/clojure-lsp/default.nix b/pkgs/development/tools/misc/clojure-lsp/default.nix
index 095968a2d084..8783d217c1fa 100644
--- a/pkgs/development/tools/misc/clojure-lsp/default.nix
+++ b/pkgs/development/tools/misc/clojure-lsp/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     description = "Language Server Protocol (LSP) for Clojure";
     homepage = "https://github.com/clojure-lsp/clojure-lsp";
     license = licenses.mit;
-    maintainers = [ maintainers.ericdallo maintainers.babariviere ];
+    maintainers = with maintainers; [ ericdallo babariviere ];
     platforms = graalvm11-ce.meta.platforms;
   };
 }
