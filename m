From: "Derek Collison" <derek@nats.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Revert back version, will update later
Date: Sat, 15 Jan 2022 17:49:43 +0000
Message-ID: <155136.patch.48cd19ef2b7b@nixpkgs.nixlore.dev>
In-Reply-To: <155136@nixpkgs.nixlore.dev>
References: <155136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155136/commits/48cd19ef2b7b29ba7b505c02269fb236d2d0e32e
X-GitHub-Login: derekcollison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Derek Collison <derek@nats.io>
---
 pkgs/servers/nats-server/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/nats-server/default.nix b/pkgs/servers/nats-server/default.nix
index 10bd3ff98f21..e5da3e44adfd 100644
--- a/pkgs/servers/nats-server/default.nix
+++ b/pkgs/servers/nats-server/default.nix
@@ -4,7 +4,7 @@ with lib;
 
 buildGoPackage rec {
   pname   = "nats-server";
-  version = "2.6.6";
+  version = "2.6.3";
 
   goPackagePath = "github.com/nats-io/${pname}";
 
