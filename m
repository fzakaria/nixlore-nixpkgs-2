From: "Tristan Helmich (omniIT)" <tristan.helmich@omniit.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] elasticsearch7: 7.5.1 -> 7.8.1
Date: Fri, 28 Aug 2020 11:01:06 +0000
Message-ID: <96533.patch.3d0c5ecebb3d@nixpkgs.nixlore.dev>
In-Reply-To: <96533@nixpkgs.nixlore.dev>
References: <96533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96533/commits/3d0c5ecebb3d458fdb19f34bf306275e77e516de
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/elasticsearch/7.x.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/search/elasticsearch/7.x.nix b/pkgs/servers/search/elasticsearch/7.x.nix
index 73a947066bfa..110f570280f8 100644
--- a/pkgs/servers/search/elasticsearch/7.x.nix
+++ b/pkgs/servers/search/elasticsearch/7.x.nix
@@ -17,12 +17,12 @@ let
   shas =
     if enableUnfree
     then {
-      x86_64-linux  = "1s27bzx5y8vcd95qrw6av3fhyxb45219x9ahwaxa2cygmbpighrp";
-      x86_64-darwin = "1ia3byir3i5qaarmcaysrg3dhnxjmxnf0m0kzyf61g9aiy87gb7q";
+      x86_64-linux  = "07w6lvbapirpvpl5wa33fdzykg74hk8zyv97zs3if4zqj78kcwsg";
+      x86_64-darwin = "1ph2nv8dbr73zwvf5slzs2900sky5jjafif0gvdh2lj173ph12ic";
     }
     else {
-      x86_64-linux  = "005i7d7ag10qkn7bkx7md50iihvcvc84hay2j94wvsm7yghhbmi3";
-      x86_64-darwin = "01f81720rbzdqc0g1xymhz2lflldfbnb0rh7mpki99pss28vj9sh";
+      x86_64-linux  = "1idxlb14kspqvms9n1r3pc1ff4q4pj632433fm2dwiaslyvyv7kq";
+      x86_64-darwin = "0knjk01fliklv863l5dg1j3ps3pqf4gykya8p6ry97879p5pjvcr";
     };
 in
 stdenv.mkDerivation (rec {
