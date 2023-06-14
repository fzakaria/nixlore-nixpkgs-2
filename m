From: "Andrei Zmievski" <andrei@zmievski.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] synadm: 0.41.2 -> 0.41.3
Date: Wed, 14 Jun 2023 17:02:01 +0000
Message-ID: <237796.patch.ec45fd031821@nixpkgs.nixlore.dev>
In-Reply-To: <237796@nixpkgs.nixlore.dev>
References: <237796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237796/commits/ec45fd031821a8cea0ec8c0a70c40c2576814eb3
X-GitHub-Login: andreiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JOJ0/synadm/releases/tag/v0.41.3
---
 pkgs/servers/matrix-synapse/tools/synadm.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/tools/synadm.nix b/pkgs/servers/matrix-synapse/tools/synadm.nix
index aa65d0b0d0d8..7f425b7c5e49 100644
--- a/pkgs/servers/matrix-synapse/tools/synadm.nix
+++ b/pkgs/servers/matrix-synapse/tools/synadm.nix
@@ -6,12 +6,12 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "synadm";
-  version = "0.41.2";
+  version = "0.41.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-wSpgc1umBMLCc2ThfYSuNNnzqWXyEQM0XhTuOAQaiXg=";
+    hash = "sha256-gWEgLpSE77XdocAZqN1i/vR5dvYFsgsg5zs5Dj90V/o=";
   };
 
   propagatedBuildInputs = with python3.pkgs; [
