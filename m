From: "KarukSophia" <mail@rasmuskirk.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mnamer: 2.5.3 -> 2.5.4
Date: Sat, 18 Sep 2021 20:38:48 +0000
Message-ID: <138459.patch.b6d517774cb4@nixpkgs.nixlore.dev>
In-Reply-To: <138459@nixpkgs.nixlore.dev>
References: <138459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138459/commits/b6d517774cb41b6ba685223b6f7adf941b0ca26f
X-GitHub-Login: rasmus-kirk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mnamer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/mnamer/default.nix b/pkgs/applications/misc/mnamer/default.nix
index dd634ae7f137..cad389bf0b9e 100644
--- a/pkgs/applications/misc/mnamer/default.nix
+++ b/pkgs/applications/misc/mnamer/default.nix
@@ -2,13 +2,13 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "mnamer";
-  version = "2.5.3";
+  version = "2.5.4";
 
   src = fetchFromGitHub {
     owner = "jkwill87";
     repo = "mnamer";
     rev = version;
-    sha256 = "1frrvfhp85fh82yw9yb6n61by8qp1v7f3c0f623njxk1afawhccd";
+    sha256 = "sha256-fONQq/RboWHFuEFU7HP1ThUpSjOIlkg54c2WlMUKwuk=";
   };
 
   propagatedBuildInputs = with python3Packages; [
