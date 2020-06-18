From: "Marek Mahut" <marek.mahut@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/wasabibackend: fixing description
Date: Thu, 18 Jun 2020 12:21:19 +0000
Message-ID: <90884.patch.d07ba3e96281@nixpkgs.nixlore.dev>
In-Reply-To: <90884@nixpkgs.nixlore.dev>
References: <90884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90884/commits/d07ba3e96281ef7713eb1f91b0ba8bc7b3886b8d
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: 1000101 <b1000101@pm.me>
---
 nixos/modules/services/networking/wasabibackend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/wasabibackend.nix b/nixos/modules/services/networking/wasabibackend.nix
index e7d2a2c186e1..6eacffe709b0 100644
--- a/nixos/modules/services/networking/wasabibackend.nix
+++ b/nixos/modules/services/networking/wasabibackend.nix
@@ -90,7 +90,7 @@ in {
         passwordFile = mkOption {
           type = types.nullOr types.path;
           default = null;
-          description = "File that contains the password the the RPC user.";
+          description = "File that contains the password of the RPC user.";
         };
       };
 
