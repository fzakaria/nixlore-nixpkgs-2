From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.codecov: 2.1.12 -> 2.1.13
Date: Sun, 23 Apr 2023 15:58:57 +0000
Message-ID: <227829.patch.f1eb2df82ef9@nixpkgs.nixlore.dev>
In-Reply-To: <227829@nixpkgs.nixlore.dev>
References: <227829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227829/commits/f1eb2df82ef910afe2c882475a32c3cf5e1789be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/codecov/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/codecov/default.nix b/pkgs/development/python-modules/codecov/default.nix
index d63de1631a23..4aaf0a403be0 100644
--- a/pkgs/development/python-modules/codecov/default.nix
+++ b/pkgs/development/python-modules/codecov/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "codecov";
-  version = "2.1.12";
+  version = "2.1.13";
 
   src = fetchFromGitHub {
     owner = "codecov";
     repo = "codecov-python";
-    rev = "v${version}";
-    sha256 = "0bdk1cp3hxydpx9knqfv88ywwzw7yqhywi0inxjd6x53qh75prqy";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-cZEpAw8uv/XGiGzdBZ9MnabNaTP0did2GT+BkKMJM/E=";
   };
 
   propagatedBuildInputs = [
