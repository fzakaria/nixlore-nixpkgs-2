From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] matrix-synapse: 1.32.0 -> 1.32.1
Date: Wed, 21 Apr 2021 12:40:22 +0000
Message-ID: <120052.patch.e23e353e99c0@nixpkgs.nixlore.dev>
In-Reply-To: <120052@nixpkgs.nixlore.dev>
References: <120052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120052/commits/e23e353e99c06f5b05bbcc946b948ad7f2dd630b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/matrix-org/synapse/releases/tag/v1.32.1
(cherry picked from commit 7c5a6c46480441048bf09fe191f08d8c811d2f07)
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index f30030b2cf15..bebec4ec4ae5 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -10,11 +10,11 @@ let
 in
 buildPythonApplication rec {
   pname = "matrix-synapse";
-  version = "1.32.0";
+  version = "1.32.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-CuPO5+zZitDvMjAxAkmEyVFxdZeqzjFH/7wDLvcUgSM=";
+    sha256 = "sha256-A9ZWoZq+ZeUeQkqb84q1PG7BEBL2sVyG3qwRq0AqsNk=";
   };
 
   patches = [
