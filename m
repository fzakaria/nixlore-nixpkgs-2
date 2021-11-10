From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] proj: minor formatting fix
Date: Wed, 10 Nov 2021 15:18:54 +0000
Message-ID: <145371.patch.bd23ca01dd6a@nixpkgs.nixlore.dev>
In-Reply-To: <145371@nixpkgs.nixlore.dev>
References: <145371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145371/commits/bd23ca01dd6a35b7569255a6e059fd41cac4723e
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/proj/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
index 42cda110419f..134532308c88 100644
--- a/pkgs/development/libraries/proj/default.nix
+++ b/pkgs/development/libraries/proj/default.nix
@@ -21,8 +21,9 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Z2nruyowC3NG4Wb8AFBL0PME/zp9D7SwQdMSl6VjH/w=";
   };
 
-  patches = [ (fetchpatch {
-  name = "Make-CApi-test-cross-platform.patch";
+  patches = [
+    (fetchpatch {
+      name = "Make-CApi-test-cross-platform.patch";
       url = "https://github.com/OSGeo/PROJ/commit/ac113a8898cded7f5359f1edd3abc17a78eee9b4.patch";
       sha256 = "0gz2xa5nxzck5c0yr7cspv3kw4cz3fxb2yic76w7qfvxidi7z1s1";
     })
