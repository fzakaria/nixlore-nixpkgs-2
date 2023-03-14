From: "David Arnold" <david.arnold@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] fixup! d31dfbfd13ce65294f1ceb015147ba5d03b8bedf
Date: Tue, 14 Mar 2023 03:48:57 +0000
Message-ID: <221109.patch.5f4b6954ba09@nixpkgs.nixlore.dev>
In-Reply-To: <221109@nixpkgs.nixlore.dev>
References: <221109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221109/commits/5f4b6954ba09aa0da84ee9f12cbd3e891cf2539e
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/nixos-containers.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
index 366b7a2d26f4..66e72c732fa0 100644
--- a/nixos/modules/virtualisation/nixos-containers.nix
+++ b/nixos/modules/virtualisation/nixos-containers.nix
@@ -482,7 +482,6 @@ in
               '';
               type = lib.mkOptionType {
                 name = "Toplevel NixOS config";
-                # TODO (during review): clarify whether `lib` be extended with nixos-lib - remove this comment
                 merge = loc: defs: ((import "${toString config.nixpkgs}/nixos/lib" {}).evalSystemConfiguration {
                   modules =
                     let
