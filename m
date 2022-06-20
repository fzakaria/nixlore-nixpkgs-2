From: "Jan Moeller" <jan.moeller0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] batsignal: 1.3.5 -> 1.5.0
Date: Mon, 20 Jun 2022 21:36:05 +0000
Message-ID: <178369.patch.33b6501c8e20@nixpkgs.nixlore.dev>
In-Reply-To: <178369@nixpkgs.nixlore.dev>
References: <178369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178369/commits/33b6501c8e2083a793f666c8862511047fd5b09c
X-GitHub-Login: croissong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/batsignal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/batsignal/default.nix b/pkgs/applications/misc/batsignal/default.nix
index c998309bdd33..f7e0597e0705 100644
--- a/pkgs/applications/misc/batsignal/default.nix
+++ b/pkgs/applications/misc/batsignal/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "batsignal";
-  version = "1.3.5";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     owner = "electrickite";
     repo = "batsignal";
     rev = version;
-    sha256 = "sha256-bBa3eKBT43G/Q8gYluW2gH5qcmp/SsrF06onyGlg+UI=";
+    sha256 = "sha256-gZMGbw7Ij1IVQSWOqG/91YrbWTG3I3l6Yp11QbVCfyY=";
   };
 
   buildInputs = [ libnotify glib ];
