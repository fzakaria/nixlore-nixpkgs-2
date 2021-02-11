From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] bitlbee-facebook: Correct patch hash
Date: Thu, 11 Feb 2021 11:59:40 +0000
Message-ID: <112760.patch.b18dea973055@nixpkgs.nixlore.dev>
In-Reply-To: <112760@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760/commits/b18dea97305510070b0ec6c29482b830bf83de88
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../networking/instant-messengers/bitlbee-facebook/default.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
index dde98d69331d..ca04ed851e37 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     (fetchpatch {
         name = "FB_ORCA_AGENT_version_bump.patch";
         url = "https://github.com/bitlbee/bitlbee-facebook/commit/49ea312d98b0578b9b2c1ff759e2cfa820a41f4d.patch";
-        sha256 = "1c7ipbjg3560hg90zmg9r599287xfka1f7wxhiqzknikcjrcj8br";
+        sha256 = "0nzyyg8pw4f2jcickcpxq7r2la5wgl7q6iz94lhzybrkhss5753d";
       }
     )
   ];
