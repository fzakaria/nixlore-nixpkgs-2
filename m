From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ncpamixer: 1.3.3.1 -> unstable-2021-10-17
Date: Tue, 28 Jun 2022 19:36:43 +0000
Message-ID: <179478.patch.f66f2a44cf18@nixpkgs.nixlore.dev>
In-Reply-To: <179478@nixpkgs.nixlore.dev>
References: <179478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179478/commits/f66f2a44cf18f02874e7860a4c6b1b66af1bfc28
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/ncpamixer/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/ncpamixer/default.nix b/pkgs/applications/audio/ncpamixer/default.nix
index 7663d1745d2f..f929d9b6f1f7 100644
--- a/pkgs/applications/audio/ncpamixer/default.nix
+++ b/pkgs/applications/audio/ncpamixer/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "ncpamixer";
-  version = "1.3.3.1";
+  version = "unstable-2021-10-17";
 
   src = fetchFromGitHub {
     owner = "fulhax";
     repo = "ncpamixer";
-    rev = version;
-    sha256 = "1v3bz0vpgh18257hdnz3yvbnl51779g1h5b265zgc21ks7m1jw5z";
+    rev = "4faf8c27d4de55ddc244f372cbf5b2319d0634f7";
+    sha256 = "sha256-ElbxdAaXAY0pj0oo2IcxGT+K+7M5XdCgom0XbJ9BxW4=";
   };
 
   nativeBuildInputs = [ cmake pkg-config ];
