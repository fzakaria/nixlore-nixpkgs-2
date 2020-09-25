From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skanlite: 2.0.1 -> 2.2.0
Date: Fri, 25 Sep 2020 13:22:58 +0000
Message-ID: <98750.patch.24e869be1060@nixpkgs.nixlore.dev>
In-Reply-To: <98750@nixpkgs.nixlore.dev>
References: <98750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98750/commits/24e869be1060b80cbd7f47882b13ecd10944e916
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/skanlite/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/skanlite/default.nix b/pkgs/applications/office/skanlite/default.nix
index 3c97c145c74b..8e583f99a1a4 100644
--- a/pkgs/applications/office/skanlite/default.nix
+++ b/pkgs/applications/office/skanlite/default.nix
@@ -4,13 +4,13 @@
 }:
 
 let
-  minorVersion = "2.0";
+  minorVersion = "2.2";
 in mkDerivation rec {
-  name = "skanlite-2.0.1";
+  name = "skanlite-2.2.0";
 
   src = fetchurl {
     url    = "mirror://kde/stable/skanlite/${minorVersion}/${name}.tar.xz";
-    sha256 = "0dh2v8029gkhcf3pndcxz1zk2jgpihgd30lmplgirilxdq9l2i9v";
+    sha256 = "VP7MOZdUe64XIVr3r0aKIl1IPds3vjBTZzOS3N3VhOQ=";
   };
 
   nativeBuildInputs = [ cmake kdoctools extra-cmake-modules ];
