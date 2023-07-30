From: "Babeuh" <babeuh@rlglr.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] multiviewer-for-f1: 1.24.2 -> 1.25.0
Date: Sun, 30 Jul 2023 10:52:28 +0000
Message-ID: <246175.patch.2a905b54726a@nixpkgs.nixlore.dev>
In-Reply-To: <246175@nixpkgs.nixlore.dev>
References: <246175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246175/commits/2a905b54726a4d636e6cb85480f8beeee8b994af
X-GitHub-Login: babeuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/multiviewer-for-f1/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/video/multiviewer-for-f1/default.nix b/pkgs/applications/video/multiviewer-for-f1/default.nix
index 0c6dbe8e7a95..6201166f80e7 100644
--- a/pkgs/applications/video/multiviewer-for-f1/default.nix
+++ b/pkgs/applications/video/multiviewer-for-f1/default.nix
@@ -24,15 +24,15 @@
 }:
 
 let
-  id = "118976581";
+  id = "119283326";
 in
 stdenvNoCC.mkDerivation rec {
   pname = "multiviewer-for-f1";
-  version = "1.24.2";
+  version = "1.25.0";
 
   src = fetchurl {
     url = "https://releases.multiviewer.dev/download/${id}/multiviewer-for-f1_${version}_amd64.deb";
-    sha256 = "sha256-zll639fQFdrNvIj/4ECqEGxQw4VgfERGlti7opSmSi0=";
+    sha256 = "sha256-dHR6XppKndcmQKxGUg2clij8ElfccLQ6AIVtf/AF3qs=";
   };
 
   nativeBuildInputs = [
