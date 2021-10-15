From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/x11/display-managers: add session type
Date: Fri, 15 Oct 2021 12:24:36 +0000
Message-ID: <141760.patch.43cba712a20e@nixpkgs.nixlore.dev>
In-Reply-To: <141760@nixpkgs.nixlore.dev>
References: <141760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141760/commits/43cba712a20eeb8b338a028e489b99b5be52a3c2
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/display-managers/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
index 7fc8db95a485..ca8ed8f95b68 100644
--- a/nixos/modules/services/x11/display-managers/default.nix
+++ b/nixos/modules/services/x11/display-managers/default.nix
@@ -216,6 +216,7 @@ in
       };
 
       session = mkOption {
+        type = with types; listOf attrs;
         default = [];
         example = literalExpression
           ''
