From: "Luis De Siqueira" <luis@pleme.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] remove extra line
Date: Tue, 17 Jan 2023 21:19:46 +0000
Message-ID: <211287.patch.8fbbd48b87ca@nixpkgs.nixlore.dev>
In-Reply-To: <211287@nixpkgs.nixlore.dev>
References: <211287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211287/commits/8fbbd48b87ca753d3c4b40440ff2f4be608d7086
X-GitHub-Login: drzln
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/consul.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
index f1c36138be3e..efc59d192a00 100644
--- a/nixos/modules/services/networking/consul.nix
+++ b/nixos/modules/services/networking/consul.nix
@@ -42,7 +42,6 @@ in
         '';
       };
 
-
       webUi = mkOption {
         type = types.bool;
         default = false;
