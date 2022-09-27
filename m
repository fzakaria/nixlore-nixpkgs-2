From: "James Carragher" <james@carragher.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] drop wrapProgram args to line below for clarity
Date: Tue, 27 Sep 2022 14:51:18 +0000
Message-ID: <193191.patch.64a6249fc9fa@nixpkgs.nixlore.dev>
In-Reply-To: <193191@nixpkgs.nixlore.dev>
References: <193191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193191/commits/64a6249fc9fac8ddd60a58fbf612997f1c2a8803
X-GitHub-Login: jcarrag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/react-native-debugger/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/react-native-debugger/default.nix b/pkgs/development/tools/react-native-debugger/default.nix
index 534b97b79011..6909c59a92b3 100644
--- a/pkgs/development/tools/react-native-debugger/default.nix
+++ b/pkgs/development/tools/react-native-debugger/default.nix
@@ -89,7 +89,8 @@ stdenv.mkDerivation rec {
       --set-rpath ${rpath}:$out/lib \
       $out/share/react-native-debugger
 
-    wrapProgram $out/share/react-native-debugger --add-flags --no-sandbox
+    wrapProgram $out/share/react-native-debugger \
+      --add-flags --no-sandbox
 
     ln -s $out/share/react-native-debugger $out/bin/react-native-debugger
 
