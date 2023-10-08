From: "Yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.forgejo: Add yayayayaka to maintainers
Date: Sun, 08 Oct 2023 22:17:14 +0000
Message-ID: <259856.patch.7688b2505678@nixpkgs.nixlore.dev>
In-Reply-To: <259856@nixpkgs.nixlore.dev>
References: <259856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259856/commits/7688b25056784aff70f6a852fb203016a8ea0c6e
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/forgejo.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index a4b0a256cbe9..834d223783ce 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -44,7 +44,7 @@ let
   ]);
   makeGForgejoTest = type: nameValuePair type (makeTest {
     name = "forgejo-${type}";
-    meta.maintainers = with maintainers; [ bendlas emilylange ];
+    meta.maintainers = with maintainers; [ bendlas emilylange yayayayaka ];
 
     nodes = {
       server = { config, pkgs, ... }: {
