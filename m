From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] keycloak: 22.0.1 -> 22.0.2
Date: Mon, 11 Sep 2023 14:24:10 +0000
Message-ID: <254566.patch.426b738897e9@nixpkgs.nixlore.dev>
In-Reply-To: <254566@nixpkgs.nixlore.dev>
References: <254566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254566/commits/426b738897e9cc314b34d09f53684f66894febd2
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/keycloak/keycloak/compare/22.0.1...22.0.2
---
 pkgs/servers/keycloak/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/keycloak/default.nix b/pkgs/servers/keycloak/default.nix
index 8a395d917caa..24d075d3b54d 100644
--- a/pkgs/servers/keycloak/default.nix
+++ b/pkgs/servers/keycloak/default.nix
@@ -18,11 +18,11 @@ let
   '';
 in stdenv.mkDerivation rec {
   pname = "keycloak";
-  version = "22.0.1";
+  version = "22.0.2";
 
   src = fetchzip {
     url = "https://github.com/keycloak/keycloak/releases/download/${version}/keycloak-${version}.zip";
-    hash = "sha256-I0tmCcXqS1nfA7ZQd0qUsSWEUYvNa/caCZU8AYWSO7Y=";
+    hash = "sha256-6A+ow34S/QIYSztPAu7Uf7IzpLZK9Kbze0GTBsSvh3U=";
   };
 
   nativeBuildInputs = [ makeWrapper jre ];
