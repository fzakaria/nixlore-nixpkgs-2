From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] gopass-summon-provider: add meta.mainProgram
Date: Sun, 24 Sep 2023 10:43:07 +0000
Message-ID: <257068.patch.f4445bec23d0@nixpkgs.nixlore.dev>
In-Reply-To: <257068@nixpkgs.nixlore.dev>
References: <257068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257068/commits/f4445bec23d09291d87b2357ef4f31f47c1a9405
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/summon.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/gopass/summon.nix b/pkgs/tools/security/gopass/summon.nix
index 51302d7ab2e1..848cff91a65d 100644
--- a/pkgs/tools/security/gopass/summon.nix
+++ b/pkgs/tools/security/gopass/summon.nix
@@ -37,5 +37,6 @@ buildGoModule rec {
     changelog = "https://github.com/gopasspw/gopass-summon-provider/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ sikmir ];
+    mainProgram = "gopass-summon-provider";
   };
 }
