From: "Heph" <srht@mrkeebs.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Added package description
Date: Sat, 12 Mar 2022 16:11:19 +0000
Message-ID: <163862.patch.18b14e2c4bff@nixpkgs.nixlore.dev>
In-Reply-To: <163862@nixpkgs.nixlore.dev>
References: <163862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163862/commits/18b14e2c4bff4e4319846187e0164d6c1c8375ad
X-GitHub-Login: heph2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/pounce.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/networking/pounce.nix b/nixos/modules/services/networking/pounce.nix
index 6049cb184e86..0eac4ef457a4 100644
--- a/nixos/modules/services/networking/pounce.nix
+++ b/nixos/modules/services/networking/pounce.nix
@@ -65,6 +65,9 @@ in
         type = types.package;
         default = pkgs.pounce;
         defaultText = "pkgs.pounce";
+        description = ''
+          Set version of pounce package to use.
+        '';
       };
 
       hostAddress = mkOption {
