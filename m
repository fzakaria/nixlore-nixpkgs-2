From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/development/python-modules/plyer/default.nix
Date: Mon, 06 Sep 2021 14:00:42 +0000
Message-ID: <136902.patch.ede2c6e6394f@nixpkgs.nixlore.dev>
In-Reply-To: <136902@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902/commits/ede2c6e6394f938232bf7b36a03ec13913e30ade
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/plyer/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
index 3b711676690d..bc8eaf88917d 100644
--- a/pkgs/development/python-modules/plyer/default.nix
+++ b/pkgs/development/python-modules/plyer/default.nix
@@ -59,6 +59,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/kivy/plyer";
     license = licenses.mit;
     maintainers = with maintainers; [ rski ];
-    broken = stdenv.isDarwin;
   };
 }
