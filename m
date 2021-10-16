From: "flexagoon" <flexagoon@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pidgin: 2.14.6 -> 2.14.8
Date: Sat, 16 Oct 2021 23:18:26 +0000
Message-ID: <141923.patch.78a66307961e@nixpkgs.nixlore.dev>
In-Reply-To: <141923@nixpkgs.nixlore.dev>
References: <141923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141923/commits/78a66307961e05ebaf412043a8de56ab73f4d57b
X-GitHub-Login: flexagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/pidgin/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
index 0f1acc1c7cce..341d9e1d840c 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
@@ -17,11 +17,11 @@
 let unwrapped = stdenv.mkDerivation rec {
   pname = "pidgin";
   majorVersion = "2";
-  version = "${majorVersion}.14.6";
+  version = "${majorVersion}.14.8";
 
   src = fetchurl {
     url = "mirror://sourceforge/pidgin/${pname}-${version}.tar.bz2";
-    sha256 = "bb45f7c032f9efd6922a5dbf2840995775e5584771b23992d04f6eff7dff5336";
+    sha256 = "1jjc15pfyw3012q5ffv7q4r88wv07ndqh0wakyxa2k0w4708b01z";
   };
 
   nativeBuildInputs = [ makeWrapper ];
