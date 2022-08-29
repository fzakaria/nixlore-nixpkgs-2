From: "pkharvey" <kayharvey@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 20211016 -> 20220823
Date: Mon, 29 Aug 2022 22:40:38 +0000
Message-ID: <188874.patch.22354b30a391@nixpkgs.nixlore.dev>
In-Reply-To: <188874@nixpkgs.nixlore.dev>
References: <188874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188874/commits/22354b30a39175cb3152700d58235acf46d31b1f
X-GitHub-Login: pkharvey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index b10d817d9e49..95d33d6f1eec 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -4,11 +4,11 @@
 }:
 python2.pkgs.buildPythonApplication rec {
   pname = "chirp-daily";
-  version = "20211016";
+  version = "20220823";
 
   src = fetchurl {
     url = "https://trac.chirp.danplanet.com/chirp_daily/daily-${version}/${pname}-${version}.tar.gz";
-    sha256 = "13xzqnhvnw6yipv4izkq0s9ykyl9pc5ifpr1ii8xfp28ch706qyw";
+    sha256 = "sha256-V+8HQAYU2XjOYeku0XEHqkY4m0XjiUBxM61QcupnlVM=";
   };
 
   propagatedBuildInputs = with python2.pkgs; [
