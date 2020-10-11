From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metasrht: 0.50.2 -> 0.51.2
Date: Sun, 11 Oct 2020 13:58:54 +0000
Message-ID: <100246.patch.284836b44310@nixpkgs.nixlore.dev>
In-Reply-To: <100246@nixpkgs.nixlore.dev>
References: <100246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100246/commits/284836b44310931e2c97d88d3bc5787939f84ede
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/sourcehut/meta.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
index 9d2f71eaebeb..6cbae6715172 100644
--- a/pkgs/applications/version-management/sourcehut/meta.nix
+++ b/pkgs/applications/version-management/sourcehut/meta.nix
@@ -5,7 +5,7 @@
 , sshpubkeys, weasyprint }:
 
 let
-  version = "0.50.2";
+  version = "0.51.2";
 
   buildAPI = src: buildGoModule {
     inherit src version;
@@ -20,7 +20,7 @@ in buildPythonPackage rec {
   src = fetchgit {
     url = "https://git.sr.ht/~sircmpwn/meta.sr.ht";
     rev = version;
-    sha256 = "utS/HMFtHPAP1QRYd4WAFApyBPRY5UD72ANmC/SU93c=";
+    sha256 = "0c9y1hzx3dj0awxrhkzrcsmy6q9fqm6v6dbp9y1ria3v47xa3nv7";
   };
 
   nativeBuildInputs = srht.nativeBuildInputs;
