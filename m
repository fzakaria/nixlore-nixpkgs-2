From: "Miles Breslin" <milesbreslin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] evscript: Update repository owner to unrelentingtech
Date: Mon, 21 Jun 2021 02:53:33 +0000
Message-ID: <127621.patch.a72e0d2ab3fc@nixpkgs.nixlore.dev>
In-Reply-To: <127621@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621/commits/a72e0d2ab3fcd1c4d0d1899cd7da36071644210a
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/evscript/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
index f774ce01d784..825b3cd328da 100644
--- a/pkgs/tools/inputmethods/evscript/default.nix
+++ b/pkgs/tools/inputmethods/evscript/default.nix
@@ -5,16 +5,16 @@ rustPlatform.buildRustPackage rec {
   version = "unstable-2021-06-16";
 
   src = fetchFromGitHub {
-    owner = "myfreeweb";
+    owner = "unrelentingtech";
     repo = pname;
     rev = "410603abf4810320bf79bde90cc85367b71a8b12";
     sha256 = "sha256-apq3kHipEX6zOTNwqpIQR46JqmeE7EKVSOGrNNSkyu8=";
   };
 
-  cargoHash = "sha256-h1Znx69mFIXCs0x3AtFT2brSbdfMJGB0Ht7v4HDfEqM=";
+  cargoHash = "sha256-1aR9/fhJQ+keRIxSG2cpY1HTalE6nM+MTb1Za3Tot28=";
 
   meta = with lib; {
-    homepage = "https://github.com/myfreeweb/evscript";
+    homepage = "https://github.com/unrelentingtech/evscript";
     description = "A tiny sandboxed Dyon scripting environment for evdev input devices";
     license = licenses.unlicense;
     maintainers = with maintainers; [ milesbreslin ];
