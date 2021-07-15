From: "boppyt" <71049646+boppyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/games/osu-lazer/default.nix
Date: Thu, 15 Jul 2021 15:03:40 +0000
Message-ID: <130283.patch.af72bf007b1d@nixpkgs.nixlore.dev>
In-Reply-To: <130283@nixpkgs.nixlore.dev>
References: <130283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130283/commits/af72bf007b1d230b40a4f3b214e77b8868283173
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: oxalica <oxalicc@pm.me>
---
 pkgs/games/osu-lazer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/osu-lazer/default.nix b/pkgs/games/osu-lazer/default.nix
index ac2058d40933..d4ae6046f1c6 100644
--- a/pkgs/games/osu-lazer/default.nix
+++ b/pkgs/games/osu-lazer/default.nix
@@ -16,7 +16,7 @@ let
 
 in stdenv.mkDerivation rec {
   pname = "osu-lazer";
-  version = "2021.707.0-lazer";
+  version = "2021.707.0";
 
   src = fetchFromGitHub {
     owner = "ppy";
