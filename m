From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mirakurun: set the LOGO_DATA_DIR_PATH environment variable
Date: Mon, 15 Aug 2022 09:46:27 +0000
Message-ID: <186773.patch.bc37ac72d456@nixpkgs.nixlore.dev>
In-Reply-To: <186773@nixpkgs.nixlore.dev>
References: <186773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186773/commits/bc37ac72d4565ea475be86071957162c038f97be
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 664b01f0829987affdaa361207bfd0b698db0ec2)
---
 nixos/modules/services/video/mirakurun.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/video/mirakurun.nix b/nixos/modules/services/video/mirakurun.nix
index 35303b2332c6..632c2b697f05 100644
--- a/nixos/modules/services/video/mirakurun.nix
+++ b/nixos/modules/services/video/mirakurun.nix
@@ -189,6 +189,7 @@ in
           CHANNELS_CONFIG_PATH = "/etc/mirakurun/channels.yml";
           SERVICES_DB_PATH = "/var/lib/mirakurun/services.json";
           PROGRAMS_DB_PATH = "/var/lib/mirakurun/programs.json";
+          LOGO_DATA_DIR_PATH = "/var/lib/mirakurun/logos";
           NODE_ENV = "production";
         };
 
