From: "fluepke" <fabian@luepke.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] Add default value for foldersFromFilesStructure
Date: Tue, 02 Feb 2021 20:48:40 +0000
Message-ID: <111682.patch.4d2b20168930@nixpkgs.nixlore.dev>
In-Reply-To: <111682@nixpkgs.nixlore.dev>
References: <111682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111682/commits/4d2b2016893029556e472ab39a0e9b2a3afb88eb
X-GitHub-Login: Fluepke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 232aea143a79..45cd03d35738 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -202,6 +202,7 @@ let
         };
         foldersFromFilesStructure = mkOption {
           type = types.bool;
+          default = true;
           description = "Maintain folder structure";
         };
       };
