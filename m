From: "tpob" <tpob@tpob.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] radian: add missing dependency
Date: Wed, 30 Nov 2022 08:36:25 +0000
Message-ID: <203725.patch.6faab9826b56@nixpkgs.nixlore.dev>
In-Reply-To: <203725@nixpkgs.nixlore.dev>
References: <203725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203725/commits/6faab9826b567d4117ac393f568194e11de955ed
X-GitHub-Login: TTTPOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/radian/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/radian/default.nix b/pkgs/development/python-modules/radian/default.nix
index c15a0058740a..3c404bf475f4 100644
--- a/pkgs/development/python-modules/radian/default.nix
+++ b/pkgs/development/python-modules/radian/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , lineedit
 , pexpect
+, prompt-toolkit
 , ptyprocess
 , pygments
 , pyte
@@ -43,6 +44,7 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [
     lineedit
+    prompt-toolkit
     pygments
     rchitect
     six
