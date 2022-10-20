From: "Et7f3" <elie.brami@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages.interp: specify iconv library for darwin
Date: Thu, 20 Oct 2022 21:26:10 +0000
Message-ID: <196979.patch.e8327603e110@nixpkgs.nixlore.dev>
In-Reply-To: <196979@nixpkgs.nixlore.dev>
References: <196979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196979/commits/e8327603e11047d582727ab9928c63ebbef77b56
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5fb3813e3992..bedcb83ebd1d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -500,6 +500,7 @@ let
     # sort -t '=' -k 2
     deldir = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];
     gam = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];
+    interp = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];
     RcppArmadillo = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];
     quantreg = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];
     rmutil = lib.optionals stdenv.isDarwin [ pkgs.libiconv ];
