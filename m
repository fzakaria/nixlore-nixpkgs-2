From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rocmPackages: rpp, mivisionx, meta package sets
Date: Thu, 12 Oct 2023 12:33:18 +0000
Message-ID: <260299.rc1356746315@nixpkgs.nixlore.dev>
In-Reply-To: <260299.rc1356725264@nixpkgs.nixlore.dev>
References: <260299@nixpkgs.nixlore.dev> <260299.rc1356725264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260299#discussion_r1356746315
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidjson/git.nix b/pkgs/development/libraries/rapidjson/git.nix

Done. Only changes are below.
```diff
diff --git a/pkgs/development/libraries/rapidjson/git.nix b/pkgs/development/libraries/rapidjson/unstable.nix
similarity index 95%
rename from pkgs/development/libraries/rapidjson/git.nix
rename to pkgs/development/libraries/rapidjson/unstable.nix
index bfe989fdacdb..069f1a48e0ea 100644
--- a/pkgs/development/libraries/rapidjson/git.nix
+++ b/pkgs/development/libraries/rapidjson/unstable.nix
@@ -45,6 +45,6 @@ stdenv.mkDerivation rec {
     homepage = "http://rapidjson.org/";
     license = licenses.mit;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ dotlambda Madouura ];
+    maintainers = with maintainers; [ Madouura ];
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1acda3b80a44..9108d62c8da5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24699,7 +24699,7 @@ with pkgs;
 
   rapidjson = callPackage ../development/libraries/rapidjson { };
 
-  rapidjson-unstable = callPackage ../development/libraries/rapidjson/git.nix { };
+  rapidjson-unstable = callPackage ../development/libraries/rapidjson/unstable.nix { };
 
   rapidxml = callPackage ../development/libraries/rapidxml { };
```
