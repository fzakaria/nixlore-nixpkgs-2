From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprpaper: unstable-2022-07-04 -> unstable-2022-07-24
Date: Sun, 24 Jul 2022 16:34:38 +0000
Message-ID: <182717.patch.3bf6fc58622e@nixpkgs.nixlore.dev>
In-Reply-To: <182717@nixpkgs.nixlore.dev>
References: <182717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182717/commits/3bf6fc58622edd66769944f971d53cbb56b908a1
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/wayland/hyprpaper/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/wayland/hyprpaper/default.nix b/pkgs/tools/wayland/hyprpaper/default.nix
index 188bf40fead1..20c329f1512c 100644
--- a/pkgs/tools/wayland/hyprpaper/default.nix
+++ b/pkgs/tools/wayland/hyprpaper/default.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "hyprpaper";
-  version = "unstable-2022-07-04";
+  version = "unstable-2022-07-24";
 
   src = fetchFromGitHub {
     owner = "hyprwm";
     repo = pname;
-    rev = "e15912e9817d79bb988085c88e313fac5ab60940";
-    sha256 = "sha256-UZSRcj+CckUDllBtmlIcwA+xXUonpJZl3zC151IV3f0=";
+    rev = "f75fcf01d1f652d55f79032a40d821d2ff78520e";
+    sha256 = "sha256-M2g4NeDoYt32j02cimCR4vWzAzauIzQVQaWgBWXDAtk=";
   };
 
   nativeBuildInputs = [
