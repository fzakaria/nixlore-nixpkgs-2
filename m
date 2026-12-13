From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/teams: add xr team
Date: Sun, 13 Dec 2026 23:40:38 +0000
Message-ID: <602120.patch.afca5d3bc64c@nixpkgs.nixlore.dev>
In-Reply-To: <602120@nixpkgs.nixlore.dev>
References: <602120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602120/commits/afca5d3bc64cd00e951a7e32e689260740a68174
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 maintainers/team-list.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index d128023df958..ec52f5e0b427 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -807,6 +807,10 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
+  xr = {
+    github = "xr";
+  };
+
   zig = {
     members = [
       RossComputerGuy
