From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beanstalkd: 1.12 -> 1.13
Date: Tue, 02 May 2023 04:06:52 +0000
Message-ID: <229399.patch.99cf3770735b@nixpkgs.nixlore.dev>
In-Reply-To: <229399@nixpkgs.nixlore.dev>
References: <229399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229399/commits/99cf3770735bbf9a4800f65e5067b14f4e185824
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/beanstalkd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/beanstalkd/default.nix b/pkgs/servers/beanstalkd/default.nix
index 71966a32cf0f..af372102f76f 100644
--- a/pkgs/servers/beanstalkd/default.nix
+++ b/pkgs/servers/beanstalkd/default.nix
@@ -1,14 +1,14 @@
 { lib, stdenv, fetchFromGitHub, installShellFiles, nixosTests }:
 
 stdenv.mkDerivation rec {
-  version = "1.12";
+  version = "1.13";
   pname = "beanstalkd";
 
   src = fetchFromGitHub {
     owner = "kr";
     repo = "beanstalkd";
     rev = "v${version}";
-    hash = "sha256-HChpVZ02l08CObrb4+ZEjBiXeQMMYi6zhSWUTDxuEao=";
+    hash = "sha256-xoudhPad4diGGE8iZaY1/4LiENlKT2dYcIR6wlQdlTU=";
   };
 
   hardeningDisable = [ "fortify" ];
