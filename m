From: "Matthias Thym" <git@thym.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/monitoring/kapacitor/default.nix
Date: Thu, 05 Oct 2023 09:20:45 +0000
Message-ID: <259152.patch.d635e36bc699@nixpkgs.nixlore.dev>
In-Reply-To: <259152@nixpkgs.nixlore.dev>
References: <259152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259152/commits/d635e36bc699a5c6a62db8d2428f699a83653e19
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove platforms meta attribute as this is automatically set for GoModules.
---
 pkgs/servers/monitoring/kapacitor/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/kapacitor/default.nix b/pkgs/servers/monitoring/kapacitor/default.nix
index 85084a72045d..4adaefa053cb 100644
--- a/pkgs/servers/monitoring/kapacitor/default.nix
+++ b/pkgs/servers/monitoring/kapacitor/default.nix
@@ -89,6 +89,5 @@ buildGoModule rec {
     license = licenses.mit;
     changelog = "https://github.com/influxdata/kapacitor/blob/master/CHANGELOG.md";
     maintainers = with maintainers; [ offline totoroot ];
-    platforms = with platforms; linux;
   };
 }
