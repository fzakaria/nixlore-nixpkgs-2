From: "Juuso Haavisto" <juuso@mail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] reintroduce accidentally removed semicolon
Date: Sat, 20 Aug 2022 11:22:48 +0000
Message-ID: <187588.patch.74b126e78c09@nixpkgs.nixlore.dev>
In-Reply-To: <187588@nixpkgs.nixlore.dev>
References: <187588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187588/commits/74b126e78c091f59e19923613ce8e49ba6fb34f0
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/opengl.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/hardware/opengl.nix b/nixos/modules/hardware/opengl.nix
index 6df522aa4431..1b4bb7c0df98 100644
--- a/nixos/modules/hardware/opengl.nix
+++ b/nixos/modules/hardware/opengl.nix
@@ -127,7 +127,7 @@ in
 
     system.requiredKernelConfig =
       lib.optional cfg.driSupport32Bit 
-      (config.lib.kernelConfig.isYes "IA32_EMULATION")
+      (config.lib.kernelConfig.isYes "IA32_EMULATION");
 
     systemd.tmpfiles.rules = [
       "L+ /run/opengl-driver - - - - ${package}"
