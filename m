From: "reixn" <reixn@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] quartus-prime-lite: move libxcrypt to multiPkgs
Date: Sun, 04 Dec 2022 05:17:05 +0000
Message-ID: <204401.patch.232eb4cef382@nixpkgs.nixlore.dev>
In-Reply-To: <204401@nixpkgs.nixlore.dev>
References: <204401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204401/commits/232eb4cef38269567a65857e187eef7cce30c2b0
X-GitHub-Login: reixn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/quartus-prime/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/quartus-prime/default.nix b/pkgs/applications/editors/quartus-prime/default.nix
index d65c0b87848c..4b47ce3f419f 100644
--- a/pkgs/applications/editors/quartus-prime/default.nix
+++ b/pkgs/applications/editors/quartus-prime/default.nix
@@ -23,7 +23,6 @@ in buildFHSUserEnv rec {
     xorg.libSM
     zlib
     dbus
-    libxcrypt
     # qsys requirements
     xorg.libXtst
     xorg.libXi
@@ -46,6 +45,7 @@ in buildFHSUserEnv rec {
     xorg.libXext
     xorg.libXrender
     libudev0-shim
+    libxcrypt
   ];
 
   passthru = { inherit unwrapped; };
