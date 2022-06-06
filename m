From: "Patsakula Nikita" <pacakula@kribrum.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add npatsakula
Date: Mon, 06 Jun 2022 10:37:18 +0000
Message-ID: <176535.patch.ac769bb15800@nixpkgs.nixlore.dev>
In-Reply-To: <176535@nixpkgs.nixlore.dev>
References: <176535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176535/commits/ac769bb1580089aaa5f21de9ff1f1bf6028928cf
X-GitHub-Login: npatsakula
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                             | 6 ++++++
 pkgs/development/libraries/cassandra-cpp-driver/default.nix | 1 +
 2 files changed, 7 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b4c4029925f7..5d0cd4ee4cb7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14784,4 +14784,10 @@
     github = "jali-clarke";
     githubId = 17733984;
   };
+  npatsakula = {
+    email = "nikita.patsakula@gmail.com";
+    name = "Patsakula Nikita";
+    github = "npatsakula";
+    githubId = 23001619;
+  };
 }
diff --git a/pkgs/development/libraries/cassandra-cpp-driver/default.nix b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
index ac2fac820ffd..fb31f1e50abb 100644
--- a/pkgs/development/libraries/cassandra-cpp-driver/default.nix
+++ b/pkgs/development/libraries/cassandra-cpp-driver/default.nix
@@ -32,5 +32,6 @@
       license = with licenses; [ asl20 ];
       platforms = platforms.x86_64;
       homepage = "https://docs.datastax.com/en/developer/cpp-driver/";
+      maintainers = [ maintainers.npatsakula ];
     };
 }
