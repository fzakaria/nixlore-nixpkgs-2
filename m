From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hovercraft: remove broken meta tag
Date: Mon, 07 Sep 2020 06:59:17 +0000
Message-ID: <97333.patch.f59f61817cf1@nixpkgs.nixlore.dev>
In-Reply-To: <97333@nixpkgs.nixlore.dev>
References: <97333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97333/commits/f59f61817cf1ea7c2b5acb416d6e769d09977278
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/hovercraft/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/hovercraft/default.nix b/pkgs/applications/misc/hovercraft/default.nix
index 6a73349f2976..34bbfe9391de 100644
--- a/pkgs/applications/misc/hovercraft/default.nix
+++ b/pkgs/applications/misc/hovercraft/default.nix
@@ -31,6 +31,5 @@ buildPythonApplication rec {
     homepage = https://github.com/regebro/hovercraft;
     license = licenses.mit;
     maintainers = with maintainers; [ goibhniu makefu ];
-    broken = true;
   };
 }
