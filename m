From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.buildbot: fix lint issues
Date: Mon, 05 Dec 2022 06:31:43 +0000
Message-ID: <204595.patch.108f679f4f80@nixpkgs.nixlore.dev>
In-Reply-To: <204595@nixpkgs.nixlore.dev>
References: <204595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204595/commits/108f679f4f80689571205adf375607b0bac49cc2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/buildbot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/buildbot/default.nix b/pkgs/development/python-modules/buildbot/default.nix
index ed6f37b5e644..c68595dcec88 100644
--- a/pkgs/development/python-modules/buildbot/default.nix
+++ b/pkgs/development/python-modules/buildbot/default.nix
@@ -47,7 +47,7 @@ let
     nativeBuildInputs = [
       makeWrapper
     ];
-  
+ 
     propagatedBuildInputs = plugins ++ package.propagatedBuildInputs;
 
     installPhase = ''
@@ -65,7 +65,7 @@ let
     pname = "buildbot";
     version = "3.7.0";
     format = "setuptools";
-  
+
     disabled = pythonOlder "3.7";
 
     src = fetchPypi {
