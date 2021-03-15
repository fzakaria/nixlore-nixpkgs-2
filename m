From: "Raphael Megzari" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/monitoring/prometheus/exporters/postgres.nix
Date: Mon, 15 Mar 2021 02:27:42 +0000
Message-ID: <116373.patch.85d54396f528@nixpkgs.nixlore.dev>
In-Reply-To: <116373@nixpkgs.nixlore.dev>
References: <116373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116373/commits/85d54396f5283bb367e21d2e0cf00c7e66471a92
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: WilliButz <WilliButz@users.noreply.github.com>
---
 .../services/monitoring/prometheus/exporters/postgres.nix       | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/postgres.nix b/nixos/modules/services/monitoring/prometheus/exporters/postgres.nix
index 6c2da2aec126..dd3bec8ec16c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/postgres.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/postgres.nix
@@ -62,7 +62,7 @@ in
         </programlisting>
 
         Note that this file needs to be available on the host on which
-        <literal>Prometheus</literal> is running.
+        this exporter is running.
       '';
     };
 
