From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nvidia: remove extra space
Date: Wed, 01 Sep 2021 12:55:30 +0000
Message-ID: <136379.patch.6aaccdcbc854@nixpkgs.nixlore.dev>
In-Reply-To: <136379@nixpkgs.nixlore.dev>
References: <136379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136379/commits/6aaccdcbc854e107da21e8766426e4d8ba8ef8be
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/video/nvidia.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
index 7c6ebdd9a2f0..cf87ca5377dd 100644
--- a/nixos/modules/hardware/video/nvidia.nix
+++ b/nixos/modules/hardware/video/nvidia.nix
@@ -23,7 +23,7 @@ let
   offloadCfg = pCfg.offload;
   primeEnabled = syncCfg.enable || offloadCfg.enable;
   nvidiaPersistencedEnabled =  cfg.nvidiaPersistenced;
-  nvidiaSettings =  cfg.nvidiaSettings;
+  nvidiaSettings = cfg.nvidiaSettings;
 in
 
 {
