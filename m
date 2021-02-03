From: "Jack Kelly" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] agate: proxy gemini links in meta
Date: Wed, 03 Feb 2021 18:40:44 +0000
Message-ID: <111791.patch.cc0e52acebd7@nixpkgs.nixlore.dev>
In-Reply-To: <111791@nixpkgs.nixlore.dev>
References: <111791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111791/commits/cc0e52acebd71e364e722c8c93a77c94c53765e5
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/gemini/agate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/gemini/agate/default.nix b/pkgs/servers/gemini/agate/default.nix
index 7c15f4769e36..558efe2fb019 100644
--- a/pkgs/servers/gemini/agate/default.nix
+++ b/pkgs/servers/gemini/agate/default.nix
@@ -14,8 +14,8 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-ey/fUHkPoWjWlLjh1WNpwMKOkdQKgFYcLwQdx2RQ3CI=";
 
   meta = with lib; {
-    homepage = "gemini://gem.limpet.net/agate";
-    changelog = "gemini://gem.limpet.net/agate";
+    homepage = "https://proxy.vulpes.one/gemini/gem.limpet.net/agate";
+    changelog = "https://proxy.vulpes.one/gemini/gem.limpet.net/agate";
     description = "Very simple server for the Gemini hypertext protocol";
     longDescription = ''
       Agate is a server for the Gemini network protocol, built with the Rust
