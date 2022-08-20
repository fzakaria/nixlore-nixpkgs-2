From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] remove trailing whitespace
Date: Sat, 20 Aug 2022 11:22:49 +0000
Message-ID: <187588.patch.6bad57a292fa@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588/commits/6bad57a292fae31dcd56cd129b6153065777b71e
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opengl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 1b4bb7c0df98..dc42bce19a13 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -126,7 +126,7 @@ in
   config = mkIf cfg.enable {
 
     system.requiredKernelConfig =
-      lib.optional cfg.driSupport32Bit 
+      lib.optional cfg.driSupport32Bit
       (config.lib.kernelConfig.isYes "IA32_EMULATION");
 
     systemd.tmpfiles.rules = [
