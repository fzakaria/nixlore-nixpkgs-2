From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql11Packages.age: 1.0.0-rc1 -> 1.1.0-rc0
Date: Tue, 13 Sep 2022 06:04:35 +0000
Message-ID: <191016.patch.16074f96ce0f@nixpkgs.nixlore.dev>
In-Reply-To: <191016@nixpkgs.nixlore.dev>
References: <191016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191016/commits/16074f96ce0f86050b5c3733df270cf342e52e77
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apache/age/releases/tag/v1.1.0-rc0
---
 pkgs/servers/sql/postgresql/ext/age.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/ext/age.nix b/pkgs/servers/sql/postgresql/ext/age.nix
index e1725f1da84d..5e88b2fdebca 100644
--- a/pkgs/servers/sql/postgresql/ext/age.nix
+++ b/pkgs/servers/sql/postgresql/ext/age.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "age";
-  version = "1.0.0-rc1";
+  version = "1.1.0-rc0";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "age";
     rev = "v${version}";
-    sha256 = "sha256-b5cBpS5xWaohRZf5H0DwzNq0BodqWDjkAP44osPVYps=";
+    sha256 = "sha256-7qQGiiFkGbS/j7ouP2Joj5EGT+ferIgYYMoTe9jmTqQ=";
   };
 
   buildInputs = [ postgresql ];
