From: "Suwon Park" <sepiabrown@naver.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] chrome-remote-desktop: add module-list.nix
Date: Thu, 03 Feb 2022 09:11:52 +0000
Message-ID: <157962.patch.84f02b277de0@nixpkgs.nixlore.dev>
In-Reply-To: <157962@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962/commits/84f02b277de081d4b9cde4670ff6ca73b93d97c3
X-GitHub-Login: sepiabrown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 1e3b8f3099b6..1c3a6655d85c 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -717,6 +717,7 @@
   ./services/networking/bitlbee.nix
   ./services/networking/blockbook-frontend.nix
   ./services/networking/charybdis.nix
+  ./services/networking/chrome-remote-desktop.nix
   ./services/networking/cjdns.nix
   ./services/networking/cntlm.nix
   ./services/networking/connman.nix
