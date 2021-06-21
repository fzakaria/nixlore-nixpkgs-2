From: "Miles Breslin" <milesbreslin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] evscript: evscript: git-47f86f0 -> git-2021-06-16
Date: Mon, 21 Jun 2021 02:53:31 +0000
Message-ID: <127621.patch.5be6789827ac@nixpkgs.nixlore.dev>
In-Reply-To: <127621@nixpkgs.nixlore.dev>
References: <127621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127621/commits/5be6789827ac24e91c653d13353c6855009223c0
X-GitHub-Login: MilesBreslin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/inputmethods/evscript/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/inputmethods/evscript/default.nix b/pkgs/tools/inputmethods/evscript/default.nix
index b8e91a741978..5d7f25f20b74 100644
--- a/pkgs/tools/inputmethods/evscript/default.nix
+++ b/pkgs/tools/inputmethods/evscript/default.nix
@@ -2,19 +2,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "evscript";
-  version = "git-${builtins.substring 0 7 src.rev}";
+  version = "git-2021-06-16";
 
   src = fetchFromGitHub {
     owner = "myfreeweb";
     repo = pname;
-    rev = "47f86f0d15add2af785ea1ff47f24d130026d1b4";
-    sha256 = "1xm8297k0d8d0aq7fxgmibr4qva4d02cb6gnnlzq77jcmnknxv14";
+    rev = "410603abf4810320bf79bde90cc85367b71a8b12";
+    sha256 = "sha256-apq3kHipEX6zOTNwqpIQR46JqmeE7EKVSOGrNNSkyu8=";
   };
 
-  cargoSha256 = "1z0xxbjnhhzn1fnc3zhvy727l88qyyfqdayj5yvf3nh23m7sr87l";
+  cargoHash = "sha256-h1Znx69mFIXCs0x3AtFT2brSbdfMJGB0Ht7v4HDfEqM=";
 
   meta = with lib; {
-    homepage = "https://github.com/myfreeweb/${pname}";
+    homepage = "https://github.com/myfreeweb/evscript";
     description = "A tiny sandboxed Dyon scripting environment for evdev input devices";
     license = licenses.unlicense;
     maintainers = with maintainers; [ milesbreslin ];
