From: "Infinidoge" <infinidoge@doge-inc.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nit: remove mysterious extra newlines
Date: Fri, 11 Feb 2022 14:23:14 +0000
Message-ID: <159251.patch.4df455ae9b04@nixpkgs.nixlore.dev>
In-Reply-To: <159251@nixpkgs.nixlore.dev>
References: <159251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159251/commits/4df455ae9b04ecccedf950ca43f8e02e2a0a5cbf
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/discord/default.nix           | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/discord/default.nix b/pkgs/applications/networking/instant-messengers/discord/default.nix
index 033d7927d42f..cad44f234688 100644
--- a/pkgs/applications/networking/instant-messengers/discord/default.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/default.nix
@@ -81,6 +81,4 @@ let
       };
     }
   );
-
-
 in packages.${branch}
