From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.click-option-group: 0.5.3 -> 0.5.5
Date: Wed, 12 Oct 2022 22:19:46 +0000
Message-ID: <195736.patch.2601e8bf883a@nixpkgs.nixlore.dev>
In-Reply-To: <195736@nixpkgs.nixlore.dev>
References: <195736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195736/commits/2601e8bf883a1570c39132325c53efb2b9eb2c4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click-option-group/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/click-option-group/default.nix b/pkgs/development/python-modules/click-option-group/default.nix
index cf39ba808452..828b6a83be1f 100644
--- a/pkgs/development/python-modules/click-option-group/default.nix
+++ b/pkgs/development/python-modules/click-option-group/default.nix
@@ -8,15 +8,15 @@
 
 buildPythonPackage rec {
   pname = "click-option-group";
-  version = "0.5.3";
+  version = "0.5.5";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
   src = fetchFromGitHub {
     owner = "click-contrib";
     repo = pname;
-    rev = "v${version}";
-    sha256 = "1w0692s8fabncpggpwl2d4dfqjjlmcia271rrb8hcz0r6nvw98ak";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-ur7ycioZmgWMp4N+MURj1ggYMzs2eauteg1B5eLkSvc=";
   };
 
   propagatedBuildInputs = [
