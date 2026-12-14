From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/immich-vectorchord-reindex: fix vectorchord override
Date: Mon, 14 Dec 2026 00:43:23 +0000
Message-ID: <602139.patch.7817548f224d@nixpkgs.nixlore.dev>
In-Reply-To: <602139@nixpkgs.nixlore.dev>
References: <602139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602139/commits/7817548f224d9b642e3564ce9657a7d488e12d34
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/web-apps/immich-vectorchord-reindex.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/web-apps/immich-vectorchord-reindex.nix b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
index da808cf64a8e..c709b873fbcb 100644
--- a/nixos/tests/web-apps/immich-vectorchord-reindex.nix
+++ b/nixos/tests/web-apps/immich-vectorchord-reindex.nix
@@ -25,7 +25,7 @@
           # See version number at https://github.com/tensorchord/VectorChord/blob/1.1.0/crates/vchordrq/src/tuples.rs#L23
           vectorchord =
             (ps.vectorchord.override {
-              cargo-pgrx_0_17_0 = pkgs.cargo-pgrx_0_16_0;
+              cargo-pgrx_0_19_4 = pkgs.cargo-pgrx_0_16_0;
             }).overrideAttrs
               (
                 finalAttrs: _: {
