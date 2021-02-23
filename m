From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update all-packages.nix
Date: Tue, 23 Feb 2021 11:03:02 +0000
Message-ID: <114103.patch.28050268b680@nixpkgs.nixlore.dev>
In-Reply-To: <114103@nixpkgs.nixlore.dev>
References: <114103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114103/commits/28050268b680d08da6bc3c21465e3845cf785c01
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 750af7e772fe..92355bc0c256 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30019,6 +30019,8 @@ in
   doing = callPackage ../applications/misc/doing  { };
 
   undervolt = callPackage ../os-specific/linux/undervolt { };
+ 
+  trafficserver = callPackage ../server/trafficserver { };
 
   alibuild = callPackage ../development/tools/build-managers/alibuild {
     python = python3;
