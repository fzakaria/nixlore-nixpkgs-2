From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qpid-cpp: bump to boost169
Date: Mon, 04 Apr 2022 11:44:44 +0000
Message-ID: <167165.patch.4ef244d18d92@nixpkgs.nixlore.dev>
In-Reply-To: <167165@nixpkgs.nixlore.dev>
References: <167165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167165/commits/4ef244d18d92f0db3470ed42da5381e8feb3d8ec
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any later version of boost causes a compilation error.
---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 65c5b9e133f0..a6f2a538c6d1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22095,7 +22095,7 @@ with pkgs;
   pypolicyd-spf = python3.pkgs.callPackage ../servers/mail/pypolicyd-spf { };
 
   qpid-cpp = callPackage ../servers/amqp/qpid-cpp {
-    boost = boost155;
+    boost = boost169;
     inherit (python2Packages) buildPythonPackage qpid-python;
   };
 
