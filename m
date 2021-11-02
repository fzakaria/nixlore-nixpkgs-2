From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ib-controller: remove phases
Date: Tue, 02 Nov 2021 14:41:15 +0000
Message-ID: <144251.patch.c9e98b6c6aa0@nixpkgs.nixlore.dev>
In-Reply-To: <144251@nixpkgs.nixlore.dev>
References: <144251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144251/commits/c9e98b6c6aa044ed04f9bfc8a9566dc0e63482d5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/ib/controller/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/office/ib/controller/default.nix b/pkgs/applications/office/ib/controller/default.nix
index 0815dfc8982f..8d241ea8303f 100644
--- a/pkgs/applications/office/ib/controller/default.nix
+++ b/pkgs/applications/office/ib/controller/default.nix
@@ -9,8 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "17a8bcgg9z3b4y38k035hm2lgvhmf8srlz59c7n2q3fdw2i95i68";
   };
 
-  phases = [ "unpackPhase" "installPhase" ];
-
   nativeBuildInputs = [ unzip ];
   buildInputs = [ jdk ib-tws ];
 
