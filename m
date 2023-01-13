From: "Philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nheko: 0.10.2 -> 0.11.0
Date: Fri, 13 Jan 2023 00:18:11 +0000
Message-ID: <210457.patch.3ce0da57f38e@nixpkgs.nixlore.dev>
In-Reply-To: <210457@nixpkgs.nixlore.dev>
References: <210457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210457/commits/3ce0da57f38e339774c10486e71ab3c53d9899a6
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nheko/default.nix         | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nheko/default.nix b/pkgs/applications/networking/instant-messengers/nheko/default.nix
index 50d68eeeba1c..a5a7ad45c8f4 100644
--- a/pkgs/applications/networking/instant-messengers/nheko/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nheko/default.nix
@@ -23,6 +23,7 @@
 , pkg-config
 , nlohmann_json
 , coeurl
+, re2
 , libevent
 , curl
 , voipSupport ? true
@@ -32,13 +33,13 @@
 
 mkDerivation rec {
   pname = "nheko";
-  version = "0.10.2";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "Nheko-Reborn";
     repo = "nheko";
     rev = "v${version}";
-    sha256 = "sha256-gid8XOZ1/hMDGNbse4GYfcAdqHiySWyy4isBgcpekIQ=";
+    sha256 = "sha256-4Xe3eRnDkgyYB+hUP8TBWTt+m29HVtgcqVEQUUsIpCY=";
   };
 
   nativeBuildInputs = [
@@ -64,6 +65,7 @@ mkDerivation rec {
     qtquickcontrols2
     qtgraphicaleffects
     qtkeychain
+    re2
     coeurl
     libevent
     curl
