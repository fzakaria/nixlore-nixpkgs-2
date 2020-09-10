From: "Vladimir Che" <58270982+vlche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update cmake62.nix
Date: Thu, 10 Sep 2020 18:00:21 +0000
Message-ID: <97683.patch.1039dd5972a0@nixpkgs.nixlore.dev>
In-Reply-To: <97683@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683/commits/1039dd5972a0afe020ed02532f1cfcfd86d3cc80
X-GitHub-Login: vlche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

foundationdb: fix, removed trailing whitespace
---
 pkgs/servers/foundationdb/cmake62.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/foundationdb/cmake62.nix b/pkgs/servers/foundationdb/cmake62.nix
index ea5e6c6cdad5..5b7c23e29fb6 100644
--- a/pkgs/servers/foundationdb/cmake62.nix
+++ b/pkgs/servers/foundationdb/cmake62.nix
@@ -66,7 +66,7 @@ let
         # fix up the use of the very weird and custom 'fdb_install' command by just
         # replacing it with cmake's ordinary version.
         postPatch = ''
-        for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do 
+        for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do
             substituteInPlace $x --replace 'fdb_install' 'install'
         done
         '';
