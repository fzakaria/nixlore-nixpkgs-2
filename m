From: "Giulio De Pasquale" <depasquale+git@giugl.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Fix whitespace
Date: Wed, 06 Apr 2022 15:37:28 +0000
Message-ID: <167550.patch.50eeecea71c2@nixpkgs.nixlore.dev>
In-Reply-To: <167550@nixpkgs.nixlore.dev>
References: <167550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167550/commits/50eeecea71c22378d072bb7158d85438330cfaab
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-unit-options.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 95e674d59116..a024904e3e0e 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -220,7 +220,7 @@ in rec {
         this unit enters the "failed" state.
       '';
     };
-    
+
     onSuccess = mkOption {
       default = [];
       type = types.listOf types.str;
