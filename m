From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seafile-server: 8.0.7 -> 8.0.8
Date: Fri, 28 Jan 2022 18:20:10 +0000
Message-ID: <157180.patch.ef362f9b9b07@nixpkgs.nixlore.dev>
In-Reply-To: <157180@nixpkgs.nixlore.dev>
References: <157180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157180/commits/ef362f9b9b07244053d89aeb4416df69693381af
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2021-43820.
https://github.com/haiwen/seafile-server/compare/v8.0.7-server...v8.0.8-server
---
 pkgs/servers/seafile-server/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
index 464c808bac06..71f1741e64df 100644
--- a/pkgs/servers/seafile-server/default.nix
+++ b/pkgs/servers/seafile-server/default.nix
@@ -10,13 +10,13 @@ let
   };
 in stdenv.mkDerivation rec {
   pname = "seafile-server";
-  version = "8.0.7";
+  version = "8.0.8";
 
   src = fetchFromGitHub {
     owner = "haiwen";
     repo = "seafile-server";
-    rev = "27dac89bb3a81c5acc3f764ce92134eb357ea64b";
-    sha256 = "1h2hxvv0l5m9nbkdyjpznb7ddk8hb8hhwj8b2lx6aqbvp8gll9q7";
+    rev = "v${version}-server";
+    sha256 = "sha256-j7RGJenvW6Lj6uZj3sMNN2qBURrF+mM79MvF3wlvBts=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config ];
