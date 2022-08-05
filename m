From: "Ben Kelly" <31394095+bezmuth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update default.nix
Date: Fri, 05 Aug 2022 03:04:58 +0000
Message-ID: <185173.patch.301f549df961@nixpkgs.nixlore.dev>
In-Reply-To: <185173@nixpkgs.nixlore.dev>
References: <185173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185173/commits/301f549df96145c2220e947f2a1f3c16aa6c6bdc
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/instant-messengers/dino/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/dino/default.nix b/pkgs/applications/networking/instant-messengers/dino/default.nix
index 3cee984d95d6..d18341b220f4 100644
--- a/pkgs/applications/networking/instant-messengers/dino/default.nix
+++ b/pkgs/applications/networking/instant-messengers/dino/default.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation rec {
   doCheck = true;
   checkPhase = ''
     runHook preCheck
-    set -e
     ./xmpp-vala-test
     ./signal-protocol-vala-test
     runHook postCheck
