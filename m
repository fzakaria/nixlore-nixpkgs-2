From: "Yisrael Dov Lebow" <lebow@lebowtech.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/programs/chromium.nix
Date: Mon, 05 Jul 2021 08:52:49 +0000
Message-ID: <129304.patch.98aa1c7e30c0@nixpkgs.nixlore.dev>
In-Reply-To: <129304@nixpkgs.nixlore.dev>
References: <129304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129304/commits/98aa1c7e30c035120cfa16030005515f6614eecc
X-GitHub-Login: yisraeldov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/programs/chromium.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 17175e9d6023..c90f5ac4bd4e 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -103,6 +103,5 @@ in
     # for brave
     environment.etc."brave/policies/managed/default.json".text = builtins.toJSON defaultProfile;
     environment.etc."brave/policies/managed/extra.json".text = builtins.toJSON cfg.extraOpts;
-
   };
 }
