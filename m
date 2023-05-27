From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tml: add changelog to meta
Date: Sat, 27 May 2023 20:00:32 +0000
Message-ID: <234489.patch.ad420b311c74@nixpkgs.nixlore.dev>
In-Reply-To: <234489@nixpkgs.nixlore.dev>
References: <234489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234489/commits/ad420b311c745438233b4e4387135bca14bbeed2
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/tml/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/text/tml/default.nix b/pkgs/tools/text/tml/default.nix
index 067671e654f1..839ac8b0ce16 100644
--- a/pkgs/tools/text/tml/default.nix
+++ b/pkgs/tools/text/tml/default.nix
@@ -21,6 +21,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "A tiny markup language for terminal output";
     homepage = "https://github.com/liamg/tml";
+    changelog = "https://github.com/liamg/tml/releases/tag/v${version}";
     license = licenses.unlicense;
     maintainers = with maintainers; [ figsoda ];
   };
