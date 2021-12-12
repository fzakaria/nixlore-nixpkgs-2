From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nheko: Add support for `jdenticon`
Date: Sun, 12 Dec 2021 23:13:28 +0000
Message-ID: <150487.patch.c4cb9fc62e74@nixpkgs.nixlore.dev>
In-Reply-To: <150487@nixpkgs.nixlore.dev>
References: <150487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150487/commits/c4cb9fc62e744ab882aaba5624fff70668797590
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nheko/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index 2e1bf3126d75..d4c37141ef0c 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -62,6 +62,7 @@ stdenv.mkDerivation rec {
       qt6Packages.qtmultimedia
       qt6Packages.qttools
       qt6Packages.qtwayland
+      qt6Packages.qt-jdenticon
       re2
       spdlog
     ]
