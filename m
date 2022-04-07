From: "Han Verstraete" <welteki@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arkade: 0.8.20 -> 0.8.22
Date: Thu, 07 Apr 2022 07:01:40 +0000
Message-ID: <167652.patch.7d80a83005c9@nixpkgs.nixlore.dev>
In-Reply-To: <167652@nixpkgs.nixlore.dev>
References: <167652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167652/commits/7d80a83005c95aff02839dd822b79e72ba7d2673
X-GitHub-Login: welteki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/arkade/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cluster/arkade/default.nix b/pkgs/applications/networking/cluster/arkade/default.nix
index 57a56e20c2e5..e1524270fabd 100644
--- a/pkgs/applications/networking/cluster/arkade/default.nix
+++ b/pkgs/applications/networking/cluster/arkade/default.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "arkade";
-  version = "0.8.20";
+  version = "0.8.22";
 
   src = fetchFromGitHub {
     owner = "alexellis";
     repo = "arkade";
     rev = version;
-    sha256 = "sha256-DIXvsYYckNlxFzeJqk3TYRQIAtafAfylyDc/a20kl+0=";
+    sha256 = "sha256-mn/UX2xNMthCtXYFUXqiiPnMltwO2Hk/qveudEYAOZ0=";
   };
 
   CGO_ENABLED = 0;
