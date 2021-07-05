From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Removing trailing whitespace
Date: Mon, 05 Jul 2021 08:52:48 +0000
Message-ID: <129304.patch.de7e93748181@nixpkgs.nixlore.dev>
In-Reply-To: <129304@nixpkgs.nixlore.dev>
References: <129304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129304/commits/de7e93748181f071d4689c319bfa1dc41573ad65
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passing editor config test
---
 nixos/modules/programs/chromium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index bbb4e2533d42..17175e9d6023 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -100,7 +100,7 @@ in
     # for google-chrome https://www.chromium.org/administrators/linux-quick-start
     environment.etc."opt/chrome/policies/managed/default.json".text = builtins.toJSON defaultProfile;
     environment.etc."opt/chrome/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
-    # for brave 
+    # for brave
     environment.etc."brave/policies/managed/default.json".text = builtins.toJSON defaultProfile;
     environment.etc."brave/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
 
