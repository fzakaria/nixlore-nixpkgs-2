From: "Robert T. McGibbon" <rmcgibbo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gradient_sdk: mark as broken
Date: Tue, 29 Dec 2020 06:11:59 +0000
Message-ID: <107866.patch.76c301e3d1af@nixpkgs.nixlore.dev>
In-Reply-To: <107866@nixpkgs.nixlore.dev>
References: <107866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107866/commits/76c301e3d1af0a58b18f4350317f04e674ab7da5
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gradient_sdk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gradient_sdk/default.nix b/pkgs/development/python-modules/gradient_sdk/default.nix
index 3ee66a1c5242..1a6004db2c71 100644
--- a/pkgs/development/python-modules/gradient_sdk/default.nix
+++ b/pkgs/development/python-modules/gradient_sdk/default.nix
@@ -21,5 +21,6 @@ buildPythonPackage rec {
     license     = licenses.mit;
     platforms   = platforms.unix;
     maintainers = with maintainers; [ freezeboy ];
+    broken = true;
   };
 }
