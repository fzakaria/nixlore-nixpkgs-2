From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/minimal: disable fontconfig
Date: Fri, 09 Dec 2022 15:10:54 +0000
Message-ID: <205318.patch.0da0fdeb7eb2@nixpkgs.nixlore.dev>
In-Reply-To: <205318@nixpkgs.nixlore.dev>
References: <205318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205318/commits/0da0fdeb7eb259343f6c28f05583aada9fd21eff
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/minimal.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/profiles/minimal.nix b/nixos/modules/profiles/minimal.nix
index d319d386f035..11ae83cffadd 100644
--- a/nixos/modules/profiles/minimal.nix
+++ b/nixos/modules/profiles/minimal.nix
@@ -14,6 +14,8 @@
 
   documentation.nixos.enable = lib.mkDefault false;
 
+  fonts.fontconfig.enable = lib.mkDefault false;
+
   programs.command-not-found.enable = lib.mkDefault false;
 
   services.logrotate.enable = lib.mkDefault false;
