From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] matrix-synapse: 1.39.0 -> 1.40.0
Date: Mon, 16 Aug 2021 19:15:42 +0000
Message-ID: <134344.patch.194824319316@nixpkgs.nixlore.dev>
In-Reply-To: <134344@nixpkgs.nixlore.dev>
References: <134344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134344/commits/1948243193167cca5346ce68e11fb816e97b6e58
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f434ed48ce3ea9f5458bd58c81c68472a6103fb)
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 6214df94be97..d27079399d9c 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -12,11 +12,11 @@ let
 in
 buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.39.0";
+  version = "1.40.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-dErfNHDUo0yGLbrRQdwbNkMVfnMfbrO3f7bsRwgRQMM=";
+    sha256 = "sha256-5RCeKTAtuFERQSoz4WinGz36tMuKtijnupPR/X02hCU=";
   };
 
   patches = [
