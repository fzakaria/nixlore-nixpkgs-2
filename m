From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/applications/misc/rofi-bluetooth/default.nix
Date: Wed, 10 Aug 2022 10:41:22 +0000
Message-ID: <185883.patch.a6fe2a02eb73@nixpkgs.nixlore.dev>
In-Reply-To: <185883@nixpkgs.nixlore.dev>
References: <185883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185883/commits/a6fe2a02eb73a51687e6117137a4a7880c10cae9
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/rofi-bluetooth/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/rofi-bluetooth/default.nix b/pkgs/applications/misc/rofi-bluetooth/default.nix
index 04559a6b581c..ed80e5d5af0e 100644
--- a/pkgs/applications/misc/rofi-bluetooth/default.nix
+++ b/pkgs/applications/misc/rofi-bluetooth/default.nix
@@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
   version = "unstable-2021-03-05";
 
   src = fetchFromGitHub {
-    repo = pname;
     owner = "nickclyde";
+    repo = "rofi-bluetooth";
     # https://github.com/nickclyde/rofi-bluetooth/issues/19
     rev = "893db1f2b549e7bc0e9c62e7670314349a29cdf2";
     sha256 = "sha256-3oROJKEQCuSnLfbJ+JSSc9hcmJTPrLHRQJsrUcaOMss=";
