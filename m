From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pulumi-aws: 5.3.0 -> 5.7.2
Date: Thu, 09 Jun 2022 18:25:48 +0000
Message-ID: <177071.patch.b7b4b839bbcf@nixpkgs.nixlore.dev>
In-Reply-To: <177071@nixpkgs.nixlore.dev>
References: <177071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177071/commits/b7b4b839bbcf62332a3a8aaec81d66cc1afa6060
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pulumi-aws/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pulumi-aws/default.nix b/pkgs/development/python-modules/pulumi-aws/default.nix
index 69a4ea692072..ce48389e9867 100644
--- a/pkgs/development/python-modules/pulumi-aws/default.nix
+++ b/pkgs/development/python-modules/pulumi-aws/default.nix
@@ -12,14 +12,14 @@
 buildPythonPackage rec {
   pname = "pulumi-aws";
   # version is independant of pulumi's.
-  version = "5.3.0";
+  version = "5.7.2";
   disabled = isPy27;
 
   src = fetchFromGitHub {
     owner = "pulumi";
     repo = "pulumi-aws";
-    rev = "v${version}";
-    sha256 = "sha256-LrWiNYJeQQvXJDOxklRO86VSiaadvkOepQVPhh2BBkk=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-oy2TBxE9zDbRc6cSml4nwibAAEq3anWngoxj6h4sYbU=";
   };
 
   propagatedBuildInputs = [
