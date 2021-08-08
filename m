From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/tests/caddy.nix: fix eval
Date: Sun, 08 Aug 2021 17:17:32 +0000
Message-ID: <133166.patch.27f0f8965b91@nixpkgs.nixlore.dev>
In-Reply-To: <133166@nixpkgs.nixlore.dev>
References: <133166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133166/commits/27f0f8965b91cf8b462fd0ff5a15cbe27746c4c5
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/caddy.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/caddy.nix b/nixos/tests/caddy.nix
index 29b227c0409b..e74759cc857a 100644
--- a/nixos/tests/caddy.nix
+++ b/nixos/tests/caddy.nix
@@ -50,6 +50,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
         };
       };
     };
+  };
 
     testScript = { nodes, ... }:
       let
