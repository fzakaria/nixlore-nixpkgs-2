From: "sveitser" <sveitser@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lispPackages_new.sbclPackages.zmq: fix build
Date: Sat, 26 Nov 2022 11:11:42 +0000
Message-ID: <203032.patch.774bfa7c78b6@nixpkgs.nixlore.dev>
In-Reply-To: <203032@nixpkgs.nixlore.dev>
References: <203032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203032/commits/774bfa7c78b6414522f22a78446370e74582c537
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules-new/ql.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/lisp-modules-new/ql.nix b/pkgs/development/lisp-modules-new/ql.nix
index 07dd90feb302..4df7a5b14640 100644
--- a/pkgs/development/lisp-modules-new/ql.nix
+++ b/pkgs/development/lisp-modules-new/ql.nix
@@ -190,6 +190,10 @@ let
       nativeBuildInputs = [ pkgs.zeromq ];
       nativeLibs = [ pkgs.zeromq ];
     };
+    zmq = pkg: {
+      nativeBuildInputs = [ pkgs.zeromq ];
+      nativeLibs = [ pkgs.zeromq ];
+    };
   };
 
   qlpkgs =
