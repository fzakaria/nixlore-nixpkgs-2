From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] ocs-url: fix pname
Date: Sun, 29 Jan 2023 01:43:30 +0000
Message-ID: <213269.patch.095206590818@nixpkgs.nixlore.dev>
In-Reply-To: <213269@nixpkgs.nixlore.dev>
References: <213269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213269/commits/095206590818caaf72f8b462d865145045108c28
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ocs-url/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/misc/ocs-url/default.nix b/pkgs/tools/misc/ocs-url/default.nix
index c5748d6ee4b3..0544bb6829eb 100644
--- a/pkgs/tools/misc/ocs-url/default.nix
+++ b/pkgs/tools/misc/ocs-url/default.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, fetchgit, libsForQt5 }:
 
 stdenv.mkDerivation rec {
-  name = "ocs-url";
+  pname = "ocs-url";
   version = "3.1.0";
 
   srcs = [
