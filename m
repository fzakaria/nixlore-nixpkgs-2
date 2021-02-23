From: "heroku-miraheze" <61781343+heroku-miraheze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Update all-packages.nix
Date: Tue, 23 Feb 2021 13:24:43 +0000
Message-ID: <114116.patch.81ed3897413d@nixpkgs.nixlore.dev>
In-Reply-To: <114116@nixpkgs.nixlore.dev>
References: <114116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114116/commits/81ed3897413d87d6c099cfe81997884ed4c85cbf
X-GitHub-Login: heroku-miraheze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 750af7e772fe..181ba865824b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25463,6 +25463,8 @@ in
 
   tdrop = callPackage ../applications/misc/tdrop { };
 
+  trafficserver = callPackage ../servers/trafficserver {};
+
   tre-command = callPackage ../tools/system/tre-command {};
 
   tree = callPackage ../tools/system/tree {};
