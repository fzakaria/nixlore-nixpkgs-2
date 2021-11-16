From: "Jauchi" <tst@p1ng.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] removed trailing newline
Date: Tue, 16 Nov 2021 18:41:54 +0000
Message-ID: <146291.patch.124e3180a4d3@nixpkgs.nixlore.dev>
In-Reply-To: <146291@nixpkgs.nixlore.dev>
References: <146291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146291/commits/124e3180a4d3a567b6578e6c31761beb71104249
X-GitHub-Login: Jauchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/zabbix-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/zabbix-agent.nix b/nixos/modules/services/monitoring/zabbix-agent.nix
index 65097252ced5..0b56edb469cf 100644
--- a/nixos/modules/services/monitoring/zabbix-agent.nix
+++ b/nixos/modules/services/monitoring/zabbix-agent.nix
@@ -137,7 +137,7 @@ in
         description = ''
           Set of key value pairs to include as user commands.
           If this is used, you may not use the Keyword "Include" in services.zabbixAgent.settings.
-          Key names and values must be provided as strings, you may need to include binaries in the services.zabbixAgent.extraPackages option. 
+          Key names and values must be provided as strings, you may need to include binaries in the services.zabbixAgent.extraPackages option.
         '';
         example = {
           "zfs.zpool.health[*]" = ''zpool list -H -o health $1 '';
