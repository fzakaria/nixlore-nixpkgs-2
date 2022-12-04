From: "Isabelle" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 20220823 -> 20221203
Date: Sun, 04 Dec 2022 15:17:06 +0000
Message-ID: <204489.patch.a586fbc1d027@nixpkgs.nixlore.dev>
In-Reply-To: <204489@nixpkgs.nixlore.dev>
References: <204489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204489/commits/a586fbc1d0277b6e56d16cb998b93d30ea1eeb94
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index 95d33d6f1eec..e5c226a8438d 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -4,11 +4,11 @@
 }:
 python2.pkgs.buildPythonApplication rec {
   pname = "chirp-daily";
-  version = "20220823";
+  version = "20221203";
 
   src = fetchurl {
     url = "https://trac.chirp.danplanet.com/chirp_daily/daily-${version}/${pname}-${version}.tar.gz";
-    sha256 = "sha256-V+8HQAYU2XjOYeku0XEHqkY4m0XjiUBxM61QcupnlVM=";
+    sha256 = "sha256-rZUHuLtB9JnBeYS3ZXuQ525U/ZsxWwmkTvdGQemLHhk=";
   };
 
   propagatedBuildInputs = with python2.pkgs; [
