From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] matrix-synapse: 1.61.1 -> 1.62.0
Date: Tue, 05 Jul 2022 17:21:24 +0000
Message-ID: <180259.patch.fb5e6a717248@nixpkgs.nixlore.dev>
In-Reply-To: <180259@nixpkgs.nixlore.dev>
References: <180259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180259/commits/fb5e6a7172485fdfcd9f716b43b7e3c90c4b3beb
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sumner Evans <me@sumnerevans.com>
(cherry picked from commit 8c5079ef3e3d77692d0f127b3ae8b8a120ed71d0)
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index 438b370475c6..d719916e8a67 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -11,11 +11,11 @@ in
 with python3.pkgs;
 buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.61.1";
+  version = "1.62.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-IB7YIqmWIJMxZVFWIF6HggVgjkCSok3YYMykV72p4us=";
+    sha256 = "sha256-14aHO13FCUEq3pwLUDvrI1au6i8Wykhc5d5C3tLpE3g=";
   };
 
   buildInputs = [ openssl ];
