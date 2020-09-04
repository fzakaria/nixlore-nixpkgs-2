From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hedgewars: enable build on hydra
Date: Fri, 04 Sep 2020 08:56:47 +0000
Message-ID: <97095.patch.8003bb3cda6c@nixpkgs.nixlore.dev>
In-Reply-To: <97095@nixpkgs.nixlore.dev>
References: <97095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97095/commits/8003bb3cda6c1129a705706fe00e7d150bdaa233
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was disabled when the package was marked as broken in
c33386195407e13d588ed4e13925c78d524ba86f. It has since been un-broken,
but the hydraPlatforms exception was left presumably by mistake.
---
 pkgs/games/hedgewars/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/hedgewars/default.nix b/pkgs/games/hedgewars/default.nix
index 228c6c364102..f31a44e97c09 100644
--- a/pkgs/games/hedgewars/default.nix
+++ b/pkgs/games/hedgewars/default.nix
@@ -103,6 +103,5 @@ mkDerivation rec {
        all movement on the battlefield has ceased).'';
     maintainers = with maintainers; [ kragniz fpletz ];
     inherit (ghc.meta) platforms;
-    hydraPlatforms = [];
   };
 }
