From: "Henry-Hiles" <henry@henryhiles.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] flutter350: 3.50.1 -> 3.50.3
Date: Tue, 08 Dec 2026 16:35:03 +0000
Message-ID: <599480.patch.a60df1921423@nixpkgs.nixlore.dev>
In-Reply-To: <599480@nixpkgs.nixlore.dev>
References: <599480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599480/commits/a60df1921423a251f84dc025f63f47759067c949
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/flutter/versions/3_50/data.json | 62 +++++++++----------
 1 file changed, 31 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/flutter/versions/3_50/data.json b/pkgs/development/compilers/flutter/versions/3_50/data.json
index dd35d5081971..42a82523526f 100644
--- a/pkgs/development/compilers/flutter/versions/3_50/data.json
+++ b/pkgs/development/compilers/flutter/versions/3_50/data.json
@@ -1,54 +1,54 @@
 {
-  "version": "3.50.1",
-  "engineVersion": "4d35714800b9266b6693a58e1225ecd7e9e45ed7",
+  "version": "3.50.3",
+  "engineVersion": "95122026668d749d712dbdb069255e7385e5029f",
   "channel": "stable",
-  "dartVersion": "3.14.0",
+  "dartVersion": "3.14.3",
   "dartHash": {
-    "x86_64-linux": "sha256-kPf9df4h4WQ3d434gvKAkQ2bvUgJyQAk8h3oJDXd7R0=",
-    "aarch64-linux": "sha256-K7mhlBjO2Nn1zJ5/qi3LvH3JOIKyh7jNjbhZ76GRyIg=",
-    "aarch64-darwin": "sha256-hM5+UPGKck1qKbM69cShaxYOn7ZGIuEtV1s8njQgUJs="
+    "x86_64-linux": "sha256-ZI696WKqszQJnctfm7vOfFjnuJo0OuiygpDJcjv6vgI=",
+    "aarch64-linux": "sha256-1GF5dmj1RF0o7zHy1QCthRSY3e91oYDLPeyl56Lfbpo=",
+    "aarch64-darwin": "sha256-iC2yfl92qy96QN7jaIRUO9alomv4XTVTh/8lq3TueEQ="
   },
-  "flutterHash": "sha256-kz5dbZ2qghWzx7cyppY4lqwk/U1fxjTtE0CDC+cSO64=",
+  "flutterHash": "sha256-huNbCvb5md5oUAAaoI0b8a2hoRs4plkTNBdN1U5TqLc=",
   "artifactHashes": {
     "android": {
-      "aarch64-darwin": "sha256-Z+UNFk5jK1Op1dJxj5EfAapUa3r4QvibU+sZr8Ni918=",
-      "aarch64-linux": "sha256-5N0392cTFUVt0bCLQPoRSWGIM2xKDRkS+qqI4dlZdWw=",
-      "x86_64-linux": "sha256-5N0392cTFUVt0bCLQPoRSWGIM2xKDRkS+qqI4dlZdWw="
+      "aarch64-darwin": "sha256-eg0RIQyBLLhNcXcuvpo8z7yYYEbwUgi3TUnGTZqOjk4=",
+      "aarch64-linux": "sha256-OtZVsVdi7sFImwtUYD0Sk9htYA1a1lHbFEOl6Oz+3DI=",
+      "x86_64-linux": "sha256-OtZVsVdi7sFImwtUYD0Sk9htYA1a1lHbFEOl6Oz+3DI="
     },
     "fuchsia": {
-      "aarch64-darwin": "sha256-VVXts714ynEI0mfibJMYBoLGugD7U9pApean8+jV3cU=",
-      "aarch64-linux": "sha256-VVXts714ynEI0mfibJMYBoLGugD7U9pApean8+jV3cU=",
-      "x86_64-linux": "sha256-VVXts714ynEI0mfibJMYBoLGugD7U9pApean8+jV3cU="
+      "aarch64-darwin": "sha256-OPHidr3LBLiQvIqISqrLnBFNvBRD/5RChTIJ0Mlxmhg=",
+      "aarch64-linux": "sha256-OPHidr3LBLiQvIqISqrLnBFNvBRD/5RChTIJ0Mlxmhg=",
+      "x86_64-linux": "sha256-OPHidr3LBLiQvIqISqrLnBFNvBRD/5RChTIJ0Mlxmhg="
     },
     "ios": {
-      "aarch64-darwin": "sha256-c5A5FaeGubfrF2pGe9BZ/3zPsyyGPzFuwtYGSiHJkPQ=",
-      "aarch64-linux": "sha256-c5A5FaeGubfrF2pGe9BZ/3zPsyyGPzFuwtYGSiHJkPQ=",
-      "x86_64-linux": "sha256-c5A5FaeGubfrF2pGe9BZ/3zPsyyGPzFuwtYGSiHJkPQ="
+      "aarch64-darwin": "sha256-x228ki+46bc5EFsMGoDgHUFo/3nIjzW68ZRdxgFdDC8=",
+      "aarch64-linux": "sha256-x228ki+46bc5EFsMGoDgHUFo/3nIjzW68ZRdxgFdDC8=",
+      "x86_64-linux": "sha256-x228ki+46bc5EFsMGoDgHUFo/3nIjzW68ZRdxgFdDC8="
     },
     "linux": {
-      "aarch64-darwin": "sha256-qwBWDM9HO+WOESkFd8RuUrS2ViCKwCkTp/Pt8y7gFP0=",
-      "aarch64-linux": "sha256-qwBWDM9HO+WOESkFd8RuUrS2ViCKwCkTp/Pt8y7gFP0=",
-      "x86_64-linux": "sha256-3GnKHLrI/Nm8/PXk39kr/a7vpnWc2UOHxnwZ1JVxbeY="
+      "aarch64-darwin": "sha256-jIo7pCrbs7VnAfpU+PBOaAchom9jx6WY2+d8chj2wBo=",
+      "aarch64-linux": "sha256-jIo7pCrbs7VnAfpU+PBOaAchom9jx6WY2+d8chj2wBo=",
+      "x86_64-linux": "sha256-ORO0m6ZcvrtGwJ9MhaO8RxBsX7oyzLYzsy1dkoBnJDs="
     },
     "macos": {
-      "aarch64-darwin": "sha256-4y1nCKRUioujFxNyRD9PexBT3QwfHOlInEYd0/8UZ8U=",
-      "aarch64-linux": "sha256-4y1nCKRUioujFxNyRD9PexBT3QwfHOlInEYd0/8UZ8U=",
-      "x86_64-linux": "sha256-4y1nCKRUioujFxNyRD9PexBT3QwfHOlInEYd0/8UZ8U="
+      "aarch64-darwin": "sha256-b0ktewWUjSP5i46q3KdYdpg7fcG+8tiv6+GHA+j17SA=",
+      "aarch64-linux": "sha256-b0ktewWUjSP5i46q3KdYdpg7fcG+8tiv6+GHA+j17SA=",
+      "x86_64-linux": "sha256-b0ktewWUjSP5i46q3KdYdpg7fcG+8tiv6+GHA+j17SA="
     },
     "universal": {
-      "aarch64-darwin": "sha256-+Q8DRs+p8Qpmcl+NWZRh62Tet9FWHWpfW9F3fRioncM=",
-      "aarch64-linux": "sha256-bGAQwvhSDh197vrGwpOOd829WqTQM9OUD7s1kZVY04w=",
-      "x86_64-linux": "sha256-+4QmfA4QfyvvtkdaTxvSgd3JZnPmGsBkbjzuTYKmHmA="
+      "aarch64-darwin": "sha256-9X3KyWXHzk9E/Q7ce87XbXTYVzClhMo2p+dZkb7FWNY=",
+      "aarch64-linux": "sha256-E9nafkX5/gb4+zsggwAGy+6TBWvI4ag2nc7j6JN3dhA=",
+      "x86_64-linux": "sha256-f79SK698EMWRWiWZ9Kc2x/8akqGroFIeRuTBJqT78yk="
     },
     "web": {
-      "aarch64-darwin": "sha256-kBN9qmYyK+pP54+5XuFqwuctNKudeBiKSGymw/dwy+k=",
-      "aarch64-linux": "sha256-kBN9qmYyK+pP54+5XuFqwuctNKudeBiKSGymw/dwy+k=",
-      "x86_64-linux": "sha256-kBN9qmYyK+pP54+5XuFqwuctNKudeBiKSGymw/dwy+k="
+      "aarch64-darwin": "sha256-5wbn08DdQ3HbbZvG/vewGehCAdnkbHMbjLcfRfYN/zk=",
+      "aarch64-linux": "sha256-5wbn08DdQ3HbbZvG/vewGehCAdnkbHMbjLcfRfYN/zk=",
+      "x86_64-linux": "sha256-5wbn08DdQ3HbbZvG/vewGehCAdnkbHMbjLcfRfYN/zk="
     },
     "windows": {
-      "aarch64-darwin": "sha256-KzGN9su3g8MpJBuS/RQLX2N+U/OhpfYNbw/+V28/sco=",
-      "aarch64-linux": "sha256-KzGN9su3g8MpJBuS/RQLX2N+U/OhpfYNbw/+V28/sco=",
-      "x86_64-linux": "sha256-Q3kLwApUBaP1/55B5davCLXWnrLl0KqCoFQMLl4WcMw="
+      "aarch64-darwin": "sha256-3vyqGimBB8riAm/628g6i9UjqMSTx6R+dgWPYbPFHsg=",
+      "aarch64-linux": "sha256-3vyqGimBB8riAm/628g6i9UjqMSTx6R+dgWPYbPFHsg=",
+      "x86_64-linux": "sha256-yLJUtjocOIH5iI88KMKorWit7nbno1Oy0T5RPmML2Uo="
     }
   },
   "pubspecLock": {
