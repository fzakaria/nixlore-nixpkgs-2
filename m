From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python37Packages.poetry: 1.0.9 -> 1.0.10
Date: Sun, 26 Jul 2020 13:06:07 +0000
Message-ID: <93913.patch.4e697083d92c@nixpkgs.nixlore.dev>
In-Reply-To: <93913@nixpkgs.nixlore.dev>
References: <93913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93913/commits/4e697083d92ce38fca36b5dc94e3774d2e0793a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/poetry/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/poetry/default.nix b/pkgs/development/python-modules/poetry/default.nix
index e0be5f5ed0aa..a81e1e52aeaa 100644
--- a/pkgs/development/python-modules/poetry/default.nix
+++ b/pkgs/development/python-modules/poetry/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "poetry";
-  version = "1.0.9";
+  version = "1.0.10";
   format = "pyproject";
   disabled = isPy27;
 
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "python-poetry";
     repo = pname;
     rev = version;
-    sha256 = "0gi1li55rim60hf1gdpgpx84zlkaj0wv12wbv7dib9malhfj3pnz";
+    sha256 = "00qfzjjs6clh93gfl1px3ma9km8qxl3f4z819nmyl58zc8ni3zyv";
   };
 
   postPatch = ''
