From: "Felix Tenley" <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etebase-server: 0.7.0 -> 0.8.3
Date: Mon, 28 Mar 2022 18:37:12 +0000
Message-ID: <166123.patch.de188a247060@nixpkgs.nixlore.dev>
In-Reply-To: <166123@nixpkgs.nixlore.dev>
References: <166123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166123/commits/de188a2470602ec8a024a951c71e4c49b718199e
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/etebase/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/etebase/default.nix b/pkgs/servers/etebase/default.nix
index 95ea71a4d3d9..e340d1ff2a50 100644
--- a/pkgs/servers/etebase/default.nix
+++ b/pkgs/servers/etebase/default.nix
@@ -11,14 +11,14 @@ in
 
 buildPythonPackage rec {
   pname = "etebase-server";
-  version = "0.7.0";
+  version = "0.8.3";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "server";
     rev = "v${version}";
-    sha256 = "1r2a7ki9w2h3l6rwqa3fzxjlqfj2lbgfrm8lynjhvcdv02s5abbi";
+    sha256 = "sha256-rPs34uzb5veiOw74SACLrDm4Io0CYH9EL9IuV38CkPY=";
   };
 
   patches = [ ./secret.patch ];
@@ -30,6 +30,7 @@ buildPythonPackage rec {
     django-cors-headers
     djangorestframework
     drf-nested-routers
+    fastapi
     msgpack
     psycopg2
     pycparser
