From: "Matthias Berndt" <matthias_berndt@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] remove unneeded import
Date: Wed, 03 May 2023 23:17:50 +0000
Message-ID: <229767.patch.feb5a3cdcd52@nixpkgs.nixlore.dev>
In-Reply-To: <229767@nixpkgs.nixlore.dev>
References: <229767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229767/commits/feb5a3cdcd523e7884a5ff4635bac63d632197b1
X-GitHub-Login: mberndt123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installer.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
index f51c631c96b3..1ac164f4b816 100644
--- a/nixos/tests/installer.nix
+++ b/nixos/tests/installer.nix
@@ -1013,7 +1013,6 @@ in {
     '';
     bootLoader = "systemd-boot";
     extraInstallerConfig = { modulesPath, ...}: {
-      imports = [ (modulesPath + "/tasks/stratis.nix") ];
       config = {
         services.stratis.enable = true;
         environment.systemPackages = [
