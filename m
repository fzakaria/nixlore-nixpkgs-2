From: "Alexander Flurie" <alex.flurie@agilityrobotics.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix whitespace issue
Date: Fri, 07 Jul 2023 19:04:47 +0000
Message-ID: <242116.patch.048f9a4adf4a@nixpkgs.nixlore.dev>
In-Reply-To: <242116@nixpkgs.nixlore.dev>
References: <242116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242116/commits/048f9a4adf4a1db1864990a7a377fb2bf9687751
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/datadog-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/datadog-agent.nix b/nixos/modules/services/monitoring/datadog-agent.nix
index def8097a2c44..1736b0c088a3 100644
--- a/nixos/modules/services/monitoring/datadog-agent.nix
+++ b/nixos/modules/services/monitoring/datadog-agent.nix
@@ -164,7 +164,7 @@ in {
       '';
       type = types.package;
     };
-    
+
     enableTraceAgent = mkOption {
       description = lib.mdDoc ''
         Whether to enable the trace agent.
