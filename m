From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] python3Packages.opensfm: limit platforms to linux
Date: Fri, 31 Dec 2021 15:49:38 +0000
Message-ID: <152957.patch.860a58d05d85@nixpkgs.nixlore.dev>
In-Reply-To: <152957@nixpkgs.nixlore.dev>
References: <152957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152957/commits/860a58d05d85f342b2d9070dfd077c4dcdab80e2
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index fc8a793a8d81..5ebcdce9dd4f 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -113,5 +113,6 @@ in buildPythonPackage rec {
     license = lib.licenses.bsd2;
     description = "Open source Structure-from-Motion pipeline from Mapillary";
     homepage = "https://opensfm.org/";
+    platforms = lib.platforms.linux;
   };
 }
