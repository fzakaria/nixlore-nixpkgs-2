From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/llama-cpp: drop newam from maintainers
Date: Sun, 13 Dec 2026 00:54:32 +0000
Message-ID: <601618.patch.f40755fec76b@nixpkgs.nixlore.dev>
In-Reply-To: <601618@nixpkgs.nixlore.dev>
References: <601618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601618/commits/f40755fec76b8e9d821ad4f3816e997afc8a3944
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/llama-cpp.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/llama-cpp.nix b/nixos/modules/services/misc/llama-cpp.nix
index 45eaae619f69..22071f819434 100644
--- a/nixos/modules/services/misc/llama-cpp.nix
+++ b/nixos/modules/services/misc/llama-cpp.nix
@@ -175,6 +175,5 @@ in
 
   meta.maintainers = with lib.maintainers; [
     azahi
-    newam
   ];
 }
