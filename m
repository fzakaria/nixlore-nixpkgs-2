From: "Viacheslav Lotsmanov" <lotsmanov89@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_Add_=E2=80=9Cjson2yaml=E2=80=9D_to_top-level?=
Date: Wed, 14 Jul 2021 13:18:00 +0000
Message-ID: <130177.patch.9cf9f71b9ea6@nixpkgs.nixlore.dev>
In-Reply-To: <130177@nixpkgs.nixlore.dev>
References: <130177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130177/commits/9cf9f71b9ea69d1256bb1c4ad62090160767d869
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a863d6d8b18dde419bbc99b0a1b794c18172fdfb)
---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0cfaca0572a5..d26148f9ab4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15551,6 +15551,8 @@ in
 
   json2hcl = callPackage ../development/tools/json2hcl { };
 
+  json2yaml = haskell.lib.justStaticExecutables haskellPackages.json2yaml;
+
   json-glib = callPackage ../development/libraries/json-glib { };
 
   json_c = callPackage ../development/libraries/json-c { };
