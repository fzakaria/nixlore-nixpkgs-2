From: "Heinz Deinhart" <heinz@nix.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] borgmatic: 1.7.15 -> 1.8.0
Date: Sat, 22 Jul 2023 08:38:13 +0000
Message-ID: <244795.patch.dd888c3d0bf8@nixpkgs.nixlore.dev>
In-Reply-To: <244795@nixpkgs.nixlore.dev>
References: <244795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244795/commits/dd888c3d0bf817bdfb0d0eed37231acda3ea0061
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/borgmatic-collective/borgmatic/releases/tag/1.8.0
---
 pkgs/tools/backup/borgmatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
index ed647cc98863..6a572cd994da 100644
--- a/pkgs/tools/backup/borgmatic/default.nix
+++ b/pkgs/tools/backup/borgmatic/default.nix
@@ -13,11 +13,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "borgmatic";
-  version = "1.7.15";
+  version = "1.8.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-esTvcybCPTayA9LCSukNc9ba8eGCTyjB883eZYy91II=";
+    sha256 = "sha256-tWHGnyQdnoevWFcgB56e97Q73ujUw5yHdUduBo7HGlo=";
   };
 
   nativeCheckInputs = with python3Packages; [ flexmock pytestCheckHook pytest-cov ];
