From: "Tom Hall" <tahall256@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nemo-qml-plugin-dbus: 2.1.23 -> 2.1.24
Date: Tue, 09 Mar 2021 20:42:20 +0000
Message-ID: <115612.patch.f6e710e95e97@nixpkgs.nixlore.dev>
In-Reply-To: <115612@nixpkgs.nixlore.dev>
References: <115612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115612/commits/f6e710e95e97eb43c836b1d4e717306a65274736
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix b/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix
index 5a680b9da9a5..a07a692f295e 100644
--- a/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix
+++ b/pkgs/development/libraries/nemo-qml-plugin-dbus/default.nix
@@ -2,14 +2,14 @@
 
 mkDerivation rec {
   pname = "nemo-qml-plugin-dbus";
-  version = "2.1.23";
+  version = "2.1.24";
 
   src = fetchFromGitLab {
     domain = "git.sailfishos.org";
     owner = "mer-core";
     repo = "nemo-qml-plugin-dbus";
     rev = version;
-    sha256 = "0ww478ds7a6h4naa7vslj6ckn9cpsgcml0q7qardkzmdmxsrv1ag";
+    sha256 = "1ilg929456d3k0xkvxa5r4k7i4kkw9i8kgah5xx1yq0d9wka0l77";
   };
 
   nativeBuildInputs = [ qmake ];
