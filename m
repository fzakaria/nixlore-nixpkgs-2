From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] treewide: remove all .upstream files
Date: Sun, 30 Jan 2022 22:13:34 +0000
Message-ID: <157452.patch.ae45cea36e67@nixpkgs.nixlore.dev>
In-Reply-To: <157452@nixpkgs.nixlore.dev>
References: <157452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157452/commits/ae45cea36e67f790b9c0a25bdf96e032d3ba0f47
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/luarocks/default.upstream | 1 -
 pkgs/servers/nosql/apache-jena/fuseki-binary.upstream | 4 ----
 2 files changed, 5 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/luarocks/default.upstream
 delete mode 100644 pkgs/servers/nosql/apache-jena/fuseki-binary.upstream

diff --git a/pkgs/development/tools/misc/luarocks/default.upstream b/pkgs/development/tools/misc/luarocks/default.upstream
deleted file mode 100644
index e69de1fe8895..000000000000
--- a/pkgs/development/tools/misc/luarocks/default.upstream
+++ /dev/null
@@ -1 +0,0 @@
-url http://luarocks.org/releases/
diff --git a/pkgs/servers/nosql/apache-jena/fuseki-binary.upstream b/pkgs/servers/nosql/apache-jena/fuseki-binary.upstream
deleted file mode 100644
index a18675347d58..000000000000
--- a/pkgs/servers/nosql/apache-jena/fuseki-binary.upstream
+++ /dev/null
@@ -1,4 +0,0 @@
-name apache-jena-fuseki
-attribute apache-jena-fuseki
-target fuseki-binary.nix
-minimize_overwrite
