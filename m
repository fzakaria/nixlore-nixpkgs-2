From: "Romanos Skiadas" <rom.skiad@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/modules/sway: Remove unsupported flag in doc
Date: Tue, 20 Sep 2022 17:52:35 +0000
Message-ID: <192110.patch.460b4b8c1a8f@nixpkgs.nixlore.dev>
In-Reply-To: <192110@nixpkgs.nixlore.dev>
References: <192110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192110/commits/460b4b8c1a8f75dd8b065e06a82e04b5d2604820
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--my-next-gpu-wont-be-nvidia is no longer supported as of 1.7
---
 nixos/modules/programs/sway.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
index 971527e1e61d..b0a766dd055f 100644
--- a/nixos/modules/programs/sway.nix
+++ b/nixos/modules/programs/sway.nix
@@ -79,7 +79,6 @@ in {
         "--verbose"
         "--debug"
         "--unsupported-gpu"
-        "--my-next-gpu-wont-be-nvidia"
       ];
       description = lib.mdDoc ''
         Command line arguments passed to launch Sway. Please DO NOT report
