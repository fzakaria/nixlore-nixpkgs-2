From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/78] iconConvTools: expand platforms to unix
Date: Wed, 30 Mar 2022 05:47:39 +0000
Message-ID: <166371.patch.9a23db6a2a43@nixpkgs.nixlore.dev>
In-Reply-To: <166371@nixpkgs.nixlore.dev>
References: <166371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166371/commits/9a23db6a2a43dc56c8b370e50f65d6b30b75a6cb
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/icon-conv-tools/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/icon-conv-tools/default.nix b/pkgs/build-support/icon-conv-tools/default.nix
index 442f1f2235fa..6791195b0bd5 100644
--- a/pkgs/build-support/icon-conv-tools/default.nix
+++ b/pkgs/build-support/icon-conv-tools/default.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Tools for icon conversion specific to nix package manager";
     maintainers = with maintainers; [ jraygauthier ];
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
