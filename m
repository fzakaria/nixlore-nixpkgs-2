From: "Noah Hendrickson" <nhendrickson@backtrace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] Fixed a few more typos. options/service attr set wasn't balanced correctly brace wise.
Date: Sat, 25 Jul 2020 18:06:17 +0000
Message-ID: <93836.patch.bb5499c98545@nixpkgs.nixlore.dev>
In-Reply-To: <93836@nixpkgs.nixlore.dev>
References: <93836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93836/commits/bb5499c985452d61ec6316790669837757b93e6b
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/teleport.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/teleport.nix b/nixos/modules/services/networking/teleport.nix
index 4bc811271ba4..3f2c339d6ad9 100644
--- a/nixos/modules/services/networking/teleport.nix
+++ b/nixos/modules/services/networking/teleport.nix
@@ -56,6 +56,7 @@ in
           teleport.yml.
         '';
       };
+    };
   };
 
     config = mkIf cfg.enable {
