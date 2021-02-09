From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] beam-modules: remove unused pc versioning
Date: Tue, 09 Feb 2021 07:36:59 +0000
Message-ID: <112477.patch.1b1af195bb1e@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477/commits/1b1af195bb1e02a5d0548d27a11a5e12d377d62a
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/default.nix b/pkgs/development/beam-modules/default.nix
index 3dcdc8c28d23..f78c66d3805a 100644
--- a/pkgs/development/beam-modules/default.nix
+++ b/pkgs/development/beam-modules/default.nix
@@ -22,8 +22,7 @@ let
       rebar3 = callPackage ../tools/build-managers/rebar3 { };
 
       # rebar3 port compiler plugin is required by buildRebar3
-      pc_1_6_0 = callPackage ./pc { };
-      pc = pc_1_6_0;
+      pc = callPackage ./pc { };
 
       fetchHex = callPackage ./fetch-hex.nix { };
 
