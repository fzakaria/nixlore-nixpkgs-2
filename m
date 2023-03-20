From: "Ryan Horiguchi" <ryan.horiguchi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonarr: 3.0.9.1549 -> 3.0.10.1566
Date: Mon, 20 Mar 2023 15:17:26 +0000
Message-ID: <222212.patch.94415abf825e@nixpkgs.nixlore.dev>
In-Reply-To: <222212@nixpkgs.nixlore.dev>
References: <222212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222212/commits/94415abf825e97066e9c2bcfd8aaf203f321a411
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sonarr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sonarr/default.nix b/pkgs/servers/sonarr/default.nix
index d47ea4c544a0..87cb27d8e79c 100644
--- a/pkgs/servers/sonarr/default.nix
+++ b/pkgs/servers/sonarr/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "sonarr";
-  version = "3.0.9.1549";
+  version = "3.0.10.1566";
 
   src = fetchurl {
     url = "https://download.sonarr.tv/v3/main/${version}/Sonarr.main.${version}.linux.tar.gz";
-    sha256 = "sha256-Ba1nrvnlmVkPI+OEpwShNxfNLrpxS+N7wsx3ajkcGoQ=";
+    sha256 = "sha256-q7rjcrvy16ZHTcjDE9pOjL3DJp5WBoIwE39LhRkEjoc=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
