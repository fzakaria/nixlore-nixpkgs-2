From: "toastal" <toastal@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] v0.020
Date: Tue, 13 Oct 2020 06:45:01 +0000
Message-ID: <100386.patch.a2d27f164188@nixpkgs.nixlore.dev>
In-Reply-To: <100386@nixpkgs.nixlore.dev>
References: <100386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100386/commits/a2d27f16418887f96b8acf8dcfa54110e32c1867
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ++++++
 pkgs/data/fonts/julia-mono/default.nix | 6 +++---
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d11e0c0dba2b..23fe7f064f6e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8683,6 +8683,12 @@
     githubId = 9853194;
     name = "Philipp Bartsch";
   };
+  toastal = {
+    email = "toastal+nix@protonmail.com";
+    github = "toastal";
+    githubId = 561087;
+    name = "toastal";
+  };
   tobim = {
     email = "nix@tobim.fastmail.fm";
     github = "tobim";
diff --git a/pkgs/data/fonts/julia-mono/default.nix b/pkgs/data/fonts/julia-mono/default.nix
index c6bcdfd3b2ae..3b808b21a9f9 100644
--- a/pkgs/data/fonts/julia-mono/default.nix
+++ b/pkgs/data/fonts/julia-mono/default.nix
@@ -1,14 +1,14 @@
 { lib, fetchzip }:
 
 let
-  version = "0.018";
+  version = "0.020";
 in fetchzip {
   name = "JuliaMono-${version}";
   url = "https://github.com/cormullion/juliamono/releases/download/v${version}/JuliaMono.zip";
-  sha256 = "0ss79a9gymbhih5pgjkg1mipmk0qsvqqwlkqcdm9fz87d7kfhby3";
+  sha256 = "001hf5jp0bvdhkqc774msnciipc36qj4zqqwznmj8cjan2y2jzvp";
 
   postFetch = ''
-    mkdir -p $out/share/fonts
+    mkdir -p $out/share/fonts/truetype
     unzip -j $downloadedFile \*.ttf -d $out/share/fonts/truetype
   '';
 
