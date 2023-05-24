From: "Scott Worley" <scottworley@scottworley.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wasm3: Spell "preInstall" correctly
Date: Wed, 24 May 2023 17:14:17 +0000
Message-ID: <233854.patch.b65ffd505ddb@nixpkgs.nixlore.dev>
In-Reply-To: <233854@nixpkgs.nixlore.dev>
References: <233854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233854/commits/b65ffd505ddb7568496c3b3fc36ead4e83acee49
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/wasm3/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/wasm3/default.nix b/pkgs/development/interpreters/wasm3/default.nix
index 036010e1356a..d5df9e66ebf4 100644
--- a/pkgs/development/interpreters/wasm3/default.nix
+++ b/pkgs/development/interpreters/wasm3/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
-    runHook preInstal
+    runHook preInstall
     install -Dm755 wasm3 -t $out/bin
     runHook postInstall
   '';
