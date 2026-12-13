From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/teams: add xr team
Date: Sun, 13 Dec 2026 23:40:38 +0000
Message-ID: <602120.patch.286c15d2b579@nixpkgs.nixlore.dev>
In-Reply-To: <602120@nixpkgs.nixlore.dev>
References: <602120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602120/commits/286c15d2b579d0b56b8cb90d4707170683a3928c
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213234038.SIHUG80SqPHVJKhjIyYvzkql7mp6hYZ_GY9yCTQ7UBo@z>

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
