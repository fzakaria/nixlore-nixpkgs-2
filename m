From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cassandra: Remove javadoc which is not shipped in new versions
Date: Wed, 23 Feb 2022 15:29:48 +0000
Message-ID: <161541.patch.7376f6488161@nixpkgs.nixlore.dev>
In-Reply-To: <161541@nixpkgs.nixlore.dev>
References: <161541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161541/commits/7376f6488161edba0eff64331eda0870bb06f90b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 72ddd738f4ca72f2bbe1d61f6706e644d9ff5aa2)
---
 pkgs/servers/nosql/cassandra/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 2d031ae9f5d2..4c1a9e89b7b0 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
        $out/LICENSE.txt \
        $out/NEWS.txt \
        $out/NOTICE.txt \
-       $out/javadoc \
        $out/share/doc/${pname}-${version}
 
     if [[ -d $out/doc ]]; then
