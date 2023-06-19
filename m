From: "apfelkuchen06" <apfelkuchen@hrnz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fanficfare: 4.8.0 -> 4.24.0
Date: Mon, 19 Jun 2023 10:53:34 +0000
Message-ID: <238558.patch.c2d16785afd7@nixpkgs.nixlore.dev>
In-Reply-To: <238558@nixpkgs.nixlore.dev>
References: <238558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238558/commits/c2d16785afd75a4c12fdb3bc49797afc3a4174e2
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/fanficfare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/text/fanficfare/default.nix b/pkgs/tools/text/fanficfare/default.nix
index 0ec80b290b90..0780f4a33b63 100644
--- a/pkgs/tools/text/fanficfare/default.nix
+++ b/pkgs/tools/text/fanficfare/default.nix
@@ -2,11 +2,11 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "FanFicFare";
-  version = "4.8.0";
+  version = "4.24.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0h20cw9z6k3z42fhl48pfxcqrk3i45zp4f4xm6pz7jqjzi17h9fk";
+    hash = "sha256-DQaiP0EIvP0gT0b0nqJT18xqd5J5tuwIp6y7bpNH6tA=";
   };
 
   propagatedBuildInputs = with python3Packages; [
