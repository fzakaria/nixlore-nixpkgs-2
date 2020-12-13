From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions.no-title-bar: 2020-05-14 -> 11
Date: Sun, 13 Dec 2020 14:15:27 +0000
Message-ID: <106828.patch.b0cc66673c05@nixpkgs.nixlore.dev>
In-Reply-To: <106828@nixpkgs.nixlore.dev>
References: <106828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106828/commits/b0cc66673c05a4ca3cf1b49c554e4baad130fba3
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix
index 5f646aff50a3..568d98a00dd0 100644
--- a/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix
+++ b/pkgs/desktops/gnome-3/extensions/no-title-bar/default.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-shell-extension-no-title-bar";
-  version = "2020-05-14";
+  version = "11";
 
   src = fetchFromGitHub {
     owner = "poehlerj";
     repo = "no-title-bar";
-    rev = "4115905e1d3df51072a2c6b173a471667181b31a";
-    sha256 = "0hcbbfapk76lr8yajacx59cyzs2c1dnccf8fq3gv3zk1z8jfqb1h";
+    rev = "V_${version}";
+    sha256 = "07ddw47binlsbyvgy4xkdjvd40zyp7nwd17r6k7w54d50vmnwhvb";
   };
 
   nativeBuildInputs = [ glib gettext ];
