From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasma5Packages.kio: use a better homepage
Date: Mon, 02 Oct 2023 20:12:13 +0000
Message-ID: <258649.patch.67d721642871@nixpkgs.nixlore.dev>
In-Reply-To: <258649@nixpkgs.nixlore.dev>
References: <258649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258649/commits/67d721642871b1373aeed827fb09da266e763113
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is actually specific to kio, and links to the source repository.
---
 pkgs/development/libraries/kde-frameworks/kio/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/libraries/kde-frameworks/kio/default.nix b/pkgs/development/libraries/kde-frameworks/kio/default.nix
index 65d47d0431d5..8815683aef65 100644
--- a/pkgs/development/libraries/kde-frameworks/kio/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kio/default.nix
@@ -30,4 +30,7 @@ mkDerivation {
   patches = [
     ./0001-Remove-impure-smbd-search-path.patch
  ];
+  meta = {
+    homepage = "https://api.kde.org/frameworks/kio/html/";
+  };
 }
