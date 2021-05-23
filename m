From: "Pavol Rusnak" <pavol@rusnak.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etebase-server: mark no longer broken on darwin
Date: Sun, 23 May 2021 22:26:52 +0000
Message-ID: <124206.patch.33fccb2f00da@nixpkgs.nixlore.dev>
In-Reply-To: <124206@nixpkgs.nixlore.dev>
References: <124206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124206/commits/33fccb2f00da7ca37331b439d151dd14c3e97f1a
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etebase/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index d16c6f011336..95ea71a4d3d9 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -52,6 +52,5 @@ buildPythonPackage rec {
     description = "An Etebase (EteSync 2.0) server so you can run your own.";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ felschr ];
-    broken = stdenv.isDarwin;
   };
 }
