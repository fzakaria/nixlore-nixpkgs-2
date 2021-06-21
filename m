From: "Birdthatcantfly" <86254368+Birdthatcantfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Mon, 21 Jun 2021 17:52:24 +0000
Message-ID: <127702.patch.40d74465ebf6@nixpkgs.nixlore.dev>
In-Reply-To: <127702@nixpkgs.nixlore.dev>
References: <127702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127702/commits/40d74465ebf6d98735c212f7fbebc8566ba30871
X-GitHub-Login: Birdthatcantfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace new download server.
---
 pkgs/games/adom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/adom/default.nix b/pkgs/games/adom/default.nix
index b40a608412ef..7f951e20fb2b 100644
--- a/pkgs/games/adom/default.nix
+++ b/pkgs/games/adom/default.nix
@@ -14,8 +14,8 @@ stdenv.mkDerivation rec {
   version = "1.2.0_pre23";
 
   src = fetchurl {
-    url = "http://ancardia.uk.to/download/adom_noteye_linux_ubuntu_64_${version}.tar.gz";
-    sha256 = "0sbn0csaqb9cqi0z5fdwvnymkf84g64csg0s9mm6fzh0sm2mi0hz";
+    url = "https://www.indiedb.com/downloads/mirror/173928/123/1ba83da5ddf924f71a65d30062611f0b";
+    sha256 = "11nlvx1cl2c5fbjxgs25lk921gsh3qwdrfzqq97mg6rpmmb180yg";
   };
 
   buildCommand = ''
