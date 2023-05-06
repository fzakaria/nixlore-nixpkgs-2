From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.nikola: enable on darwin
Date: Sat, 06 May 2023 16:23:26 +0000
Message-ID: <230365.patch.078a4801bf01@nixpkgs.nixlore.dev>
In-Reply-To: <230365@nixpkgs.nixlore.dev>
References: <230365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230365/commits/078a4801bf01345267e1a7a6bd14c0a628af5598
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nikola/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/nikola/default.nix b/pkgs/development/python-modules/nikola/default.nix
index ebde9252701e..e4990ff4af31 100644
--- a/pkgs/development/python-modules/nikola/default.nix
+++ b/pkgs/development/python-modules/nikola/default.nix
@@ -115,7 +115,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/getnikola/nikola/blob/v${version}/CHANGES.txt";
     license = licenses.mit;
     maintainers = with maintainers; [ jluttine ];
-    # All tests fail
-    broken = stdenv.isDarwin;
   };
 }
