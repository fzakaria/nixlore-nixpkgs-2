From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] Fixed a typo in the dataDir option.
Date: Sat, 25 Jul 2020 18:06:16 +0000
Message-ID: <93836.patch.c35165313833@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/c35165313833a2e06ffa29c67cb8be2a3543e255
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/teleport.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index baf762e344c6..4bc811271ba4 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -45,7 +45,7 @@ in
         type = types.path;
         default = "/var/lib/teleport/";
         description = ''
-          Directory to store Prometheus metrics data.
+          Directory to store Teleport Service data.
         '';
       };
       configText = mkOption {
