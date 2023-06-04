From: "LoveIsGrief" <loveisgrief@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zkfuse: Add description
Date: Sun, 04 Jun 2023 15:17:48 +0000
Message-ID: <235941.patch.e061b7cf31bc@nixpkgs.nixlore.dev>
In-Reply-To: <235941@nixpkgs.nixlore.dev>
References: <235941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235941/commits/e061b7cf31bc00f0daed1be870cefbfbf064cfa8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couldn't find a homepage for it as it seems to be within the sourcetree of zookeeper
---
 pkgs/tools/filesystems/zkfuse/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/filesystems/zkfuse/default.nix b/pkgs/tools/filesystems/zkfuse/default.nix
index c58dbff9ac73..cf65c818d110 100644
--- a/pkgs/tools/filesystems/zkfuse/default.nix
+++ b/pkgs/tools/filesystems/zkfuse/default.nix
@@ -34,6 +34,8 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    description = "ZooKeeper FUSE (File System in Userspace)";
+    homepage = "https://zookeeper.apache.org";
     platforms = platforms.linux;
     maintainers = with maintainers; [ cstrahan ztzg ];
     license = licenses.asl20;
