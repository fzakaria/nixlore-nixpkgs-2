From: =?utf-8?q?=D0=93=D0=BB=D0=B5=D0=BD=D0=B4=D0=B0?= <plan9git@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update default.nix
Date: Wed, 15 Feb 2023 00:33:28 +0000
Message-ID: <216407.patch.70c3bdb5eeac@nixpkgs.nixlore.dev>
In-Reply-To: <216407@nixpkgs.nixlore.dev>
References: <216407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216407/commits/70c3bdb5eeacc5b9690530e1fcc134b9fe42cc92
X-GitHub-Login: 9glenda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/apx/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/apx/default.nix b/pkgs/tools/package-management/apx/default.nix
index ce3696b3717a..ae6227747249 100644
--- a/pkgs/tools/package-management/apx/default.nix
+++ b/pkgs/tools/package-management/apx/default.nix
@@ -51,6 +51,6 @@ buildGoModule rec {
     description = "The Vanilla OS package manager";
     homepage = "https://github.com/Vanilla-OS/apx";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ dit7ya 9glenda ];
+    maintainers = with maintainers; [ dit7ya ];
   };
 }
