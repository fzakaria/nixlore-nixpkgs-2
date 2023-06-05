From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.wagtail-factories: 4.0.0 -> 4.1.0
Date: Mon, 05 Jun 2023 19:17:53 +0000
Message-ID: <236137.patch.6eea0513e4b6@nixpkgs.nixlore.dev>
In-Reply-To: <236137@nixpkgs.nixlore.dev>
References: <236137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236137/commits/6eea0513e4b62703062356442ce28f3817b4448b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wagtail-factories/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/wagtail-factories/default.nix b/pkgs/development/python-modules/wagtail-factories/default.nix
index 990fd0d8416a..42efebb8eafe 100644
--- a/pkgs/development/python-modules/wagtail-factories/default.nix
+++ b/pkgs/development/python-modules/wagtail-factories/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "wagtail-factories";
-  version = "4.0.0";
+  version = "4.1.0";
 
   src = fetchFromGitHub {
     repo = pname;
     owner = "wagtail";
-    rev = version;
-    sha256 = "sha256-JmFWf+TODQNsSSxYD/JYVhWc82o6rJL13j5J23r8J9A=";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-xNLHJ/8IZt3pzHAzr9swcL6GcIQyIjIFfoeHUW1i76U=";
   };
 
   propagatedBuildInputs = [
