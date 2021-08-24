From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-synapse: 1.40.0 -> 1.41.0
Date: Tue, 24 Aug 2021 20:36:50 +0000
Message-ID: <135595.patch.7da0e25749b4@nixpkgs.nixlore.dev>
In-Reply-To: <135595@nixpkgs.nixlore.dev>
References: <135595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135595/commits/7da0e25749b47737545b409fb3984755e08c06e3
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f1030b3ade598afa5594bb519b49216561bbd10)
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index b32af092ca96..0f3d89f2c327 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -24,11 +24,11 @@ let
 in
 with py.pkgs; buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.40.0";
+  version = "1.41.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-5RCeKTAtuFERQSoz4WinGz36tMuKtijnupPR/X02hCU=";
+    sha256 = "sha256-KLsTr8dKp8k7TcrC598ApDib7P0m9evmfdl8jbsZLdc=";
   };
 
   patches = [
