From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] honk: add `meta.changelog` attribute
Date: Sat, 19 Aug 2023 08:02:01 +0000
Message-ID: <250132.patch.57486d0e5e21@nixpkgs.nixlore.dev>
In-Reply-To: <250132@nixpkgs.nixlore.dev>
References: <250132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250132/commits/57486d0e5e214c5b4fdec24c9be9c41114b1739f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/honk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
index ab85abd939b5..4e956a36b4d2 100644
--- a/pkgs/servers/honk/default.nix
+++ b/pkgs/servers/honk/default.nix
@@ -39,6 +39,7 @@ buildGoModule rec {
   '';
 
   meta = with lib; {
+    changelog = "https://humungus.tedunangst.com/r/honk/v/v${version}/f/docs/changelog.txt";
     description = "An ActivityPub server with minimal setup and support costs.";
     homepage = "https://humungus.tedunangst.com/r/honk";
     license = licenses.isc;
