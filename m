From: "Derpford" <10187719+Derpford@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Semicolon in the *right* place this time.
Date: Wed, 17 Jun 2020 21:36:34 +0000
Message-ID: <90690.patch.0380ac6bd71e@nixpkgs.nixlore.dev>
In-Reply-To: <90690@nixpkgs.nixlore.dev>
References: <90690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90690/commits/0380ac6bd71e4c4968656de03510443758a55827
X-GitHub-Login: Derpford
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gzdoom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/gzdoom/default.nix b/pkgs/games/gzdoom/default.nix
index 810dd07aefd8..9810c09e48e3 100644
--- a/pkgs/games/gzdoom/default.nix
+++ b/pkgs/games/gzdoom/default.nix
@@ -11,8 +11,8 @@ zmusic = stdenv.mkDerivation {
     repo = "zmusic";
     rev = "${version}";
     sha256 = "0cr48xdyg4d7wckxp3vvxyw7axzyik79p72yv1i1lyacbj04advk";
-  }
-};
+  };
+}
 
 stdenv.mkDerivation rec {
   pname = "gzdoom";
