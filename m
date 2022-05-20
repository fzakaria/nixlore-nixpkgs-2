From: =?utf-8?q?Charlotte_=F0=9F=A6=9D_Delenk?= <lotte@chir.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse: 1.57.0 -> 1.58.0
Date: Fri, 20 May 2022 12:21:11 +0000
Message-ID: <173760.patch.ba4ab43ce2de@nixpkgs.nixlore.dev>
In-Reply-To: <173760@nixpkgs.nixlore.dev>
References: <173760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173760/commits/ba4ab43ce2dea309a61675da85671d245f31ba8e
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #169534

(cherry picked from commit 7f1ddd2da55978274f012cd05a3b803050cabb40)
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 235d1895e152..c81800a35617 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -11,11 +11,11 @@ in
 with python3.pkgs;
 buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.57.0";
+  version = "1.58.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-pZhm3jfpqOcLT+M4eeD8FyHtwj5EOAFESFu+4ZMoz0s=";
+    sha256 = "sha256-cY3rtmaaAimEQPU4wcMEy/QysPNCdk7yptrkctnLfDA=";
   };
 
   buildInputs = [ openssl ];
