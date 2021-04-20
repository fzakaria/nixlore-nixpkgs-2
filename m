From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] matrix-synapse: 1.32.0 -> 1.32.1
Date: Tue, 20 Apr 2021 21:08:54 +0000
Message-ID: <119981.patch.7c5a6c464804@nixpkgs.nixlore.dev>
In-Reply-To: <119981@nixpkgs.nixlore.dev>
References: <119981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119981/commits/7c5a6c46480441048bf09fe191f08d8c811d2f07
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/matrix-org/synapse/releases/tag/v1.32.1
---
 pkgs/servers/matrix-synapse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
index f0a9d1eb08c0..ba10396ed8f2 100644
--- a/pkgs/servers/matrix-synapse/default.nix
+++ b/pkgs/servers/matrix-synapse/default.nix
@@ -12,11 +12,11 @@ let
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
