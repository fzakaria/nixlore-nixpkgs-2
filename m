From: "Robin Townsend" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] matrix-synapse: 1.59.1 -> 1.60.0
Date: Thu, 02 Jun 2022 18:48:31 +0000
Message-ID: <175979.patch.27398dd89470@nixpkgs.nixlore.dev>
In-Reply-To: <175979@nixpkgs.nixlore.dev>
References: <175979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175979/commits/27398dd89470efa4926506c9ade78e61b0b060f3
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/synapse/releases/tag/v1.60.0
(cherry picked from commit bb5f5eadf42258e5cf5e4a5c4f708ae5c01035aa)
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index ce2009c4ed79..7a0297757bae 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -11,11 +11,11 @@ in
 with python3.pkgs;
 buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.59.1";
+  version = "1.60.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-EASd+tlPIYQpQP2OOHJSPDzgJZyVoigVfcC2b2c2A2o=";
+    sha256 = "sha256-sR+DZhpAkPpurPs6jSBVphYp12z8qulcQSl3ngcCrcs=";
   };
 
   buildInputs = [ openssl ];
