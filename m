From: "Matjaz" <matjaz@manifoldx.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] go-swag: 1.8.11 -> 1.8.12
Date: Wed, 29 Mar 2023 17:51:58 +0000
Message-ID: <223778.patch.8fe3f8bbe553@nixpkgs.nixlore.dev>
In-Reply-To: <223778@nixpkgs.nixlore.dev>
References: <223778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223778/commits/8fe3f8bbe553df49782da1d1b703dbd1020ae266
X-GitHub-Login: m0xj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/go-swag/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/go-swag/default.nix b/pkgs/development/tools/go-swag/default.nix
index e8f6d63ea3c3..0fc2781e5fe0 100644
--- a/pkgs/development/tools/go-swag/default.nix
+++ b/pkgs/development/tools/go-swag/default.nix
@@ -8,7 +8,7 @@ buildGoModule rec {
     owner = "swaggo";
     repo = "swag";
     rev = "v${version}";
-    sha256 = "sha256-2rnaPN4C4pn9Whk5X2z1VVxm679EUpQdumJZx5uulr4";
+    sha256 = "sha256-2rnaPN4C4pn9Whk5X2z1VVxm679EUpQdumJZx5uulr4=";
   };
 
   vendorHash = "sha256-yQPmiK1CQNn3sr482OEkdRLK6YP8CvPMA/nPGdVJbMc=";
