From: "Ian Macalinao" <ian@moving.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] remove old comment
Date: Sun, 28 Aug 2022 16:33:34 +0000
Message-ID: <188655.patch.fdf79cde903c@nixpkgs.nixlore.dev>
In-Reply-To: <188655@nixpkgs.nixlore.dev>
References: <188655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188655/commits/fdf79cde903c217e0ea541ef8c1a7de54d8328d6
X-GitHub-Login: macalinao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/move/move-cli/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/move/move-cli/default.nix b/pkgs/development/tools/move/move-cli/default.nix
index dacaac01a07a..cad97f841432 100644
--- a/pkgs/development/tools/move/move-cli/default.nix
+++ b/pkgs/development/tools/move/move-cli/default.nix
@@ -25,7 +25,6 @@ let
   z3 = z3_4_11;
   # `dotnet-sdk` only works on 64-bit systems, so we can't run
   # the Move prover on `i686`.
-  # Exclude Move prover tests until z3 4.11 is on Nixpkgs
   installProver = !stdenv.isi686;
 
   common = { buildFeatures ? [ ] }:
