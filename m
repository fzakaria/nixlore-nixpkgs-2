From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cloudflared: 2021.12.3 -> 2022.1.0
Date: Tue, 11 Jan 2022 04:27:44 +0000
Message-ID: <154422.patch.dec8eaf5dbab@nixpkgs.nixlore.dev>
In-Reply-To: <154422@nixpkgs.nixlore.dev>
References: <154422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154422/commits/dec8eaf5dbab87f43a7e6fa6e8cb997870dfc66f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cloudflared/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/cloudflared/default.nix b/pkgs/applications/networking/cloudflared/default.nix
index a3b14264e0a6..f7e2530b73d1 100644
--- a/pkgs/applications/networking/cloudflared/default.nix
+++ b/pkgs/applications/networking/cloudflared/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "cloudflared";
-  version = "2021.12.3";
+  version = "2022.1.0";
 
   src = fetchFromGitHub {
     owner  = "cloudflare";
     repo   = "cloudflared";
     rev    = version;
-    sha256 = "sha256-+T8BtYc/TBP2qL/Wfi2CDwD6VAqY/0F7QIUEhjOnLUk=";
+    sha256 = "sha256-PaC0zdsaykBP3UqjMmv+fA1z2sSNuEXonmYvwnlxRUw=";
   };
 
   vendorSha256 = null;
