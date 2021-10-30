From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fix: add tor-insecure to module-list.nix
Date: Sat, 30 Oct 2021 18:09:58 +0000
Message-ID: <143875.patch.53b9ac35fc26@nixpkgs.nixlore.dev>
In-Reply-To: <143875@nixpkgs.nixlore.dev>
References: <143875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143875/commits/53b9ac35fc26af4d812ab9f1bd5215b9702ea50f
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00d0103e6b79..f5dd551bcbdd 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -878,6 +878,7 @@
   ./services/networking/tinydns.nix
   ./services/networking/tftpd.nix
   ./services/networking/trickster.nix
+  ./services/networking/tor-insecure.nix
   ./services/networking/tox-bootstrapd.nix
   ./services/networking/tox-node.nix
   ./services/networking/toxvpn.nix
