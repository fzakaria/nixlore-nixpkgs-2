From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update nixos/modules/services/misc/osticket/default.nix
Date: Mon, 06 Dec 2021 10:07:52 +0000
Message-ID: <148959.patch.41de34e73cc2@nixpkgs.nixlore.dev>
In-Reply-To: <148959@nixpkgs.nixlore.dev>
References: <148959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148959/commits/41de34e73cc2db2bc8b9876dfd0415d31f48ea81
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aaron Andersen <aaron@fosslib.net>
---
 nixos/modules/services/misc/osticket/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/osticket/default.nix b/nixos/modules/services/misc/osticket/default.nix
index c8fac7f2bfd2..111c52e466d3 100644
--- a/nixos/modules/services/misc/osticket/default.nix
+++ b/nixos/modules/services/misc/osticket/default.nix
@@ -138,7 +138,7 @@ in
         };
 
         # Provide php for patch-shebangs
-        buildInputs = [ myPhp fakeGit ];
+        nativeBuildInputs = [ myPhp fakeGit ];
 
         patchPhase = ''
           # Patch the location of the config file and the version
