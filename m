From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mpv: add sumnerevans as maintainer
Date: Sun, 11 Apr 2021 22:55:20 +0000
Message-ID: <119194.patch.30881406d9bc@nixpkgs.nixlore.dev>
In-Reply-To: <119194@nixpkgs.nixlore.dev>
References: <119194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119194/commits/30881406d9bc5b10302c2be3f26ce69a7d0c0afd
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpv/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/mpv/default.nix b/pkgs/development/python-modules/mpv/default.nix
index 32328c496da7..2b36b6d1d329 100644
--- a/pkgs/development/python-modules/mpv/default.nix
+++ b/pkgs/development/python-modules/mpv/default.nix
@@ -28,6 +28,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "A python interface to the mpv media player";
     homepage = "https://github.com/jaseg/python-mpv";
+    maintainers = [ maintainers.sumnerevans ];
     license = licenses.agpl3Plus;
   };
 }
