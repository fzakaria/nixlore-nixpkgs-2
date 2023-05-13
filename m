From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Set mainProgram to `jupyter-notebook`
Date: Sat, 13 May 2023 12:00:31 +0000
Message-ID: <231657.patch.02344caa07d8@nixpkgs.nixlore.dev>
In-Reply-To: <231657@nixpkgs.nixlore.dev>
References: <231657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231657/commits/02344caa07d83fcb95617fafb277fe670d5ba218
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/notebook/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/notebook/default.nix b/pkgs/development/python-modules/notebook/default.nix
index 5e0d4a1b064a..ba30e6c1d798 100644
--- a/pkgs/development/python-modules/notebook/default.nix
+++ b/pkgs/development/python-modules/notebook/default.nix
@@ -82,5 +82,6 @@ buildPythonPackage rec {
     homepage = "https://jupyter.org/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fridh ];
+    mainProgram = "jupyter-notebook";
   };
 }
