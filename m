From: =?utf-8?q?J=C3=A9r=C3=B4me_LOYET?= <822436+fatpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 20200430 -> 20200807
Date: Tue, 25 Aug 2020 06:32:36 +0000
Message-ID: <96241.patch.fd51d8a3d541@nixpkgs.nixlore.dev>
In-Reply-To: <96241@nixpkgs.nixlore.dev>
References: <96241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96241/commits/fd51d8a3d541295e031d31c17d6bbb340c42fbda
X-GitHub-Login: fatpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/chirp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/radio/chirp/default.nix b/pkgs/applications/radio/chirp/default.nix
index 377619f5088c..8fb719567d55 100644
--- a/pkgs/applications/radio/chirp/default.nix
+++ b/pkgs/applications/radio/chirp/default.nix
@@ -4,11 +4,11 @@
 }:
 python2.pkgs.buildPythonApplication rec {
   pname = "chirp-daily";
-  version = "20200430";
+  version = "20200807";
 
   src = fetchurl {
     url = "https://trac.chirp.danplanet.com/chirp_daily/daily-${version}/${pname}-${version}.tar.gz";
-    sha256 = "060fzplgmpfrk6wkfaasx7phpfk90mmylk6drbwzk4f9r1655vda";
+    sha256 = "60b682793698e6427ad485546eae3a044b8290a220f190633158a2fb0e942fa0";
   };
 
   propagatedBuildInputs = with python2.pkgs; [
