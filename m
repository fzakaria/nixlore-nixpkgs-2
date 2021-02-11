From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] bitlbee-facebook: Add note for removal of the patch
Date: Thu, 11 Feb 2021 11:59:37 +0000
Message-ID: <112760.patch.a74e48c6d638@nixpkgs.nixlore.dev>
In-Reply-To: <112760@nixpkgs.nixlore.dev>
References: <112760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112760/commits/a74e48c6d6384ebc2a36ba887a35d7585b17a02d
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This TODO note should remind whoever bumps the package next to check
whether the patch can be dropped.
---
 .../networking/instant-messengers/bitlbee-facebook/default.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
index f4d454fe7a44..3f1357b9233e 100644
--- a/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
+++ b/pkgs/applications/networking/instant-messengers/bitlbee-facebook/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
     sha256 = "1yjhjhk3jzjip13lq009vlg84lm2lzwhac5jy0aq3vkcz6rp94rc";
   };
 
+  # TODO: This patch should be included with the next release after v1.2.1
+  #       these lines and the patch should be removed when this happens.
   patches = [ ./0001-Bump-the-FB_ORCA_AGENT-version-once-again-208.patch ];
 
   nativeBuildInputs = [ autoconf automake libtool pkg-config ];
