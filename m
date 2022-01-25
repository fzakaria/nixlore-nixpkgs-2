From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glibc: 2.33-71 -> 2.33-78 (security)
Date: Tue, 25 Jan 2022 12:14:56 +0000
Message-ID: <156692.patch.38f022a09e9c@nixpkgs.nixlore.dev>
In-Reply-To: <156692@nixpkgs.nixlore.dev>
References: <156692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156692/commits/38f022a09e9c0a9c372a2dc1c09736b46e7749aa
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2022/01/24/4
(cherry picked from commit 13ab7d097f2e9b94e7c7544dde9bf29c0e19a7b2)
---
 .../libraries/glibc/2.33-master.patch.gz      | Bin 78002 -> 85746 bytes
 pkgs/development/libraries/glibc/common.nix   |   2 +-
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/glibc/2.33-master.patch.gz b/pkgs/development/libraries/glibc/2.33-master.patch.gz
index fd78d3a5e8a86a00658b8049fb2ec5bf76a09e0f..13ef601408c569d3a4c8d4148e0bfe5eada587cb 100644
GIT binary patch
delta 8071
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

delta 266
zcmew~mvz%amWC~iTlMQpW4*Z!83@EycfZkLsb-4ZabarvhA1vpQzg;$`S<=9aqiMy
z>g;SZb5G^x6HB;Df<*qxYc8L$M%Pl_@A%eN?GGn=8_mi0RJ}jNYiZ+2iw)-#7R_a-
zImdbRN^!Nl+TR6IQYDd$##d7^?oKE<8pB$*X~BvXnZ`ot*cCtc|K9rYukO(yo#}^l
zq#kXp_~PjAsJFyq<=07GH5WHb**`CB*V2_A_tkzqBzY(_-!e^d`6-6*V>+oXU;hqW
z`p0qEx!}4>!r`y%`jX$xm3(D<mH&i@@4k|nU1};jil&`<JZ<hm4Jm7l7jcoSFE8IX
bS~35)p?z+7qf42kLmlI^BkOzQeOMR(4I6<s

diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
index 7cf5f8c536bc..d633a202025d 100644
--- a/pkgs/development/libraries/glibc/common.nix
+++ b/pkgs/development/libraries/glibc/common.nix
@@ -44,7 +44,7 @@
 
 let
   version = "2.33";
-  patchSuffix = "-71";
+  patchSuffix = "-78";
   sha256 = "sha256-LiVWAA4QXb1X8Layoy/yzxc73k8Nhd/8z9i35RoGd/8=";
 in
 
