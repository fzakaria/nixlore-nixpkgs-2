From: "h31sn0w" <h31sn0w@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.pytelegrambotapi: 4.0.0 -> 4.0.1
Date: Wed, 22 Sep 2021 22:43:42 +0000
Message-ID: <139027.patch.874b4d17673e@nixpkgs.nixlore.dev>
In-Reply-To: <139027@nixpkgs.nixlore.dev>
References: <139027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139027/commits/874b4d17673ec6f5cebe809d02f3bc1a329decf9
X-GitHub-Login: h31sn0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyTelegramBotAPI/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
index f53038b2e1f6..4cc5cc3a806c 100644
--- a/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
+++ b/pkgs/development/python-modules/pyTelegramBotAPI/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "pyTelegramBotAPI";
-  version = "4.0.0";
+  version = "4.0.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "6accc4af505ee5b312689eaee1a9bc93cb6ea31a2d905a877c6b47f0888c3dcc";
+    sha256 = "sha256-k5XxPLpCB0TFoxVjjjNIwF3b7suedh3tIGyJ7rim2wo=";
   };
 
   propagatedBuildInputs = [ requests ];
