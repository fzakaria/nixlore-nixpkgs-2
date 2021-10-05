From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/79] nixos/tests/containers-next: rm skipLint
Date: Tue, 05 Oct 2021 19:47:24 +0000
Message-ID: <140669.patch.29bb8dc5afde@nixpkgs.nixlore.dev>
In-Reply-To: <140669@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669/commits/29bb8dc5afdedf87779ab38db832e9108a4d5645
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/containers-next/config-activation.nix | 1 -
 nixos/tests/containers-next/migration.nix         | 2 --
 2 files changed, 3 deletions(-)

diff --git a/nixos/tests/containers-next/config-activation.nix b/nixos/tests/containers-next/config-activation.nix
index 9fa6f0a2f497..c9a3ca1500c1 100644
--- a/nixos/tests/containers-next/config-activation.nix
+++ b/nixos/tests/containers-next/config-activation.nix
@@ -94,7 +94,6 @@ in {
       };
     };
   };
-  skipLint = true;
 
   testScript = { nodes, ... }: let
     change = nodes.configchange.config.system.build.toplevel;
diff --git a/nixos/tests/containers-next/migration.nix b/nixos/tests/containers-next/migration.nix
index e80cf28e8976..fac7850bc310 100644
--- a/nixos/tests/containers-next/migration.nix
+++ b/nixos/tests/containers-next/migration.nix
@@ -160,8 +160,6 @@ in {
     };
   };
 
-  skipLint = true;
-
   testScript = { nodes, ... }: let
      new = nodes.new.config.system.build.toplevel;
   in ''
