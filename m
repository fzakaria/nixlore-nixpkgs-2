From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] Add vmConfig to nixos/default.nix
Date: Wed, 21 Apr 2021 01:45:14 +0000
Message-ID: <120015.patch.69870732ed9f@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015/commits/69870732ed9f9f203e1a026eb943af41259bad16
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/default.nix b/nixos/default.nix
index c11872f1441a..99de5ac9ccc3 100644
--- a/nixos/default.nix
+++ b/nixos/default.nix
@@ -34,6 +34,7 @@ in
 
 {
   inherit (eval) pkgs config options;
+  inherit vmConfig;
 
   system = eval.config.system.build.toplevel;
 
