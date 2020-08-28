From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] logstash7: 7.5.1 -> 7.8.1
Date: Fri, 28 Aug 2020 11:01:08 +0000
Message-ID: <96533.patch.27eed0684d9b@nixpkgs.nixlore.dev>
In-Reply-To: <96533@nixpkgs.nixlore.dev>
References: <96533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96533/commits/27eed0684d9b99e00971cb38d798fe8b9c919a56
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/logstash/7.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/logstash/7.x.nix b/pkgs/tools/misc/logstash/7.x.nix
index e7872b0c4061..a0f147097f4d 100644
--- a/pkgs/tools/misc/logstash/7.x.nix
+++ b/pkgs/tools/misc/logstash/7.x.nix
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
     url = "https://artifacts.elastic.co/downloads/logstash/${name}.tar.gz";
     sha256 =
       if enableUnfree
-      then "01l6alwgsq6yf0z9d08i0hi8g708nph1vm78nl4xbpg8h964bybj"
-      else "0nlwgaw6rmhp5b68zpp1pzsjs30b0bjzdg8f7xy6rarpk338s8yb";
+      then "06wwl5miypf7gsnqg3k7w6mkjkaxz4zvp5057c7354pkdw7zn7i9"
+      else "0yfn5ibp91nnhr7zsk61xihq01cbrjmdn65j094zjqix9z13k02d";
   };
 
   dontBuild         = true;
