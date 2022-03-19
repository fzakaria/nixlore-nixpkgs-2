From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partclone: 0.3.18 -> 0.3.19
Date: Sat, 19 Mar 2022 02:50:19 +0000
Message-ID: <164811.patch.bec5e4190fb6@nixpkgs.nixlore.dev>
In-Reply-To: <164811@nixpkgs.nixlore.dev>
References: <164811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164811/commits/bec5e4190fb65dd08104b7bcb7bf27b9dbc26bed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/partclone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/partclone/default.nix b/pkgs/tools/backup/partclone/default.nix
index 4686fcd3e647..2ccced821937 100644
--- a/pkgs/tools/backup/partclone/default.nix
+++ b/pkgs/tools/backup/partclone/default.nix
@@ -4,13 +4,13 @@
 
 stdenv.mkDerivation rec {
   pname = "partclone";
-  version = "0.3.18";
+  version = "0.3.19";
 
   src = fetchFromGitHub {
     owner = "Thomas-Tsai";
     repo = "partclone";
     rev = version;
-    sha256 = "sha256-cSxQJmuKm54AzIQbsEZhv/I8hfpaGroszdWqbRb3Ht4=";
+    sha256 = "sha256-Gl18MpBQ/JueSr+BCtOIP+EEDyHRYXNJYu9hbrQLUsI=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
