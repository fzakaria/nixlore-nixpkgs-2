From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glances: 3.2.4.2 -> 3.6.2.2
Date: Wed, 25 May 2022 18:21:29 +0000
Message-ID: <174573.patch.bfcd7eb6eb9b@nixpkgs.nixlore.dev>
In-Reply-To: <174573@nixpkgs.nixlore.dev>
References: <174573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174573/commits/bfcd7eb6eb9bfb916d32009b1f17990ff6bfe95d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/system/glances/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/system/glances/default.nix b/pkgs/applications/system/glances/default.nix
index b25065c5f1ff..fc4fa0ff4198 100644
--- a/pkgs/applications/system/glances/default.nix
+++ b/pkgs/applications/system/glances/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonApplication rec {
   pname = "glances";
-  version = "3.2.4.2";
+  version = "3.6.2.2";
   disabled = isPyPy;
 
   src = fetchFromGitHub {
     owner = "nicolargo";
     repo = "glances";
-    rev = "v${version}";
-    sha256 = "0gql61lrav3f7wbsvgc1d6vf8r0xi5xs9rz9d3sqw3wj5m90w0vq";
+    rev = "refs/tags/v${version}";
+    sha256 = "sha256-XTC2G13VI93Fa3q5rmF3/PYmleiM+pVLsmBZRz1PqWk=";
   };
 
   # Some tests fail in the sandbox (they e.g. require access to /sys/class/power_supply):
