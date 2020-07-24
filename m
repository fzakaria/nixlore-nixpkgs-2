From: "Daniel Olsen" <daniel.olsen99@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] Works
Date: Fri, 24 Jul 2020 16:26:00 +0000
Message-ID: <93777.patch.9277f69de9c5@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777/commits/9277f69de9c5b4061453a1ccfd30e209ff0194fa
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/matrix-corporal.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/matrix-corporal.nix b/nixos/modules/services/misc/matrix-corporal.nix
index 2f3e0dea2c13..f77695d43940 100644
--- a/nixos/modules/services/misc/matrix-corporal.nix
+++ b/nixos/modules/services/misc/matrix-corporal.nix
@@ -79,7 +79,7 @@ in
     services.matrix-corporal.settings = {
       Matrix.TimeoutMilliseconds = lib.mkDefault 45000;
       Reconciliation.RetryIntervalMilliseconds = lib.mkDefault 30000;
-      HttpGateway.TimeoutMilliseconds = lib.mkDefault cfg.settings.Matrix.TimeoutMilliseconds;
+      HttpGateway.TimeoutMilliseconds = 60000;
       HttpApi.TimeoutMilliseconds = lib.mkDefault 15000;
     };
 
