From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] nixos/tests/nixops: remove deprecrated grub config
Date: Sun, 01 May 2022 15:25:46 +0000
Message-ID: <171149.patch.218f70ef6e8e@nixpkgs.nixlore.dev>
In-Reply-To: <171149@nixpkgs.nixlore.dev>
References: <171149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171149/commits/218f70ef6e8ee30f7e66c9d15a249068027a14a7
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/nixops/legacy/base-configuration.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/nixops/legacy/base-configuration.nix b/nixos/tests/nixops/legacy/base-configuration.nix
index 7f1c07a5c4a9..e0a122faa6d3 100644
--- a/nixos/tests/nixops/legacy/base-configuration.nix
+++ b/nixos/tests/nixops/legacy/base-configuration.nix
@@ -20,7 +20,6 @@ in
   virtualisation.graphics = false;
   documentation.enable = false;
   services.qemuGuest.enable = true;
-  boot.loader.grub.enable = false;
 
   services.openssh.enable = true;
   users.users.root.openssh.authorizedKeys.keys = [
