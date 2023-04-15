From: "Ben Iofel" <bi@fly.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] litecli: 1.8.0 -> 1.9.0
Date: Sat, 15 Apr 2023 20:19:39 +0000
Message-ID: <226337.patch.c00203020626@nixpkgs.nixlore.dev>
In-Reply-To: <226337@nixpkgs.nixlore.dev>
References: <226337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226337/commits/c00203020626360baec5b9c2e0c5225664602623
X-GitHub-Login: benwaffle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dbcli/litecli/blob/main/CHANGELOG.md#190---2022-06-06
---
 pkgs/development/tools/database/litecli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/database/litecli/default.nix b/pkgs/development/tools/database/litecli/default.nix
index 34264dad65f6..a1ae54a6dcac 100644
--- a/pkgs/development/tools/database/litecli/default.nix
+++ b/pkgs/development/tools/database/litecli/default.nix
@@ -4,12 +4,12 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "litecli";
-  version = "1.8.0";
+  version = "1.9.0";
   disabled = python3Packages.pythonOlder "3.4";
 
   src = python3Packages.fetchPypi {
     inherit pname version;
-    sha256 = "sha256-AvaSdHlwRlw7rN/o8GjcXZbyXVsrEh+XF37wVTBEED4=";
+    sha256 = "sha256-Ia8s+gg91N8ePMqiohFxKbXxchJ1b1luoJDilndsJ6E=";
   };
 
   propagatedBuildInputs = with python3Packages; [
