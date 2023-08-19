From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] honk: add `meta.mainProgram` attribute
Date: Sat, 19 Aug 2023 08:02:00 +0000
Message-ID: <250132.patch.41b5ccc774d1@nixpkgs.nixlore.dev>
In-Reply-To: <250132@nixpkgs.nixlore.dev>
References: <250132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250132/commits/41b5ccc774d1ea048cfde6cba03a26bb0e080425
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/honk/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/honk/default.nix b/pkgs/servers/honk/default.nix
index 74ef1daa2135..ab85abd939b5 100644
--- a/pkgs/servers/honk/default.nix
+++ b/pkgs/servers/honk/default.nix
@@ -42,6 +42,7 @@ buildGoModule rec {
     description = "An ActivityPub server with minimal setup and support costs.";
     homepage = "https://humungus.tedunangst.com/r/honk";
     license = licenses.isc;
+    mainProgram = "honk";
     maintainers = with maintainers; [ huyngo ];
   };
 }
