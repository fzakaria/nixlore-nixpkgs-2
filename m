From: "Korny666" <phtde@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartgithg: 21.2.2 -> 22.1.0
Date: Tue, 22 Nov 2022 10:12:13 +0000
Message-ID: <202327.patch.4981121b4fee@nixpkgs.nixlore.dev>
In-Reply-To: <202327@nixpkgs.nixlore.dev>
References: <202327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202327/commits/4981121b4feed9564a2a27aa7747accf8e434104
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/smartgithg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/smartgithg/default.nix b/pkgs/applications/version-management/smartgithg/default.nix
index dab74a8ec5cb..885ee4a6ef93 100644
--- a/pkgs/applications/version-management/smartgithg/default.nix
+++ b/pkgs/applications/version-management/smartgithg/default.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "smartgithg";
-  version = "21.2.2";
+  version = "22.1.0";
 
   src = fetchurl {
     url = "https://www.syntevo.com/downloads/smartgit/smartgit-linux-${builtins.replaceStrings [ "." ] [ "_" ] version}.tar.gz";
-    sha256 = "10v6sg0lmjby3v8g3sk2rzzvdx5p69ia4zz2c0hbf30rk0p6gqn3";
+    sha256 = "sha256-CcujqgvNvHK4Si1KJq3vRER3SID2XKPbOXL0zd+ezpU=";
   };
 
   nativeBuildInputs = [ wrapGAppsHook ];
