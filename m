From: "Colin" <486199+c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/tools/misc/spruce/default.nix
Date: Thu, 10 Feb 2022 07:53:44 +0000
Message-ID: <158915.patch.59dffa413ad6@nixpkgs.nixlore.dev>
In-Reply-To: <158915@nixpkgs.nixlore.dev>
References: <158915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158915/commits/59dffa413ad64a78f8ab03fdf5ceb86e6d105977
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: zowoq <59103226+zowoq@users.noreply.github.com>
---
 pkgs/development/tools/misc/spruce/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/spruce/default.nix b/pkgs/development/tools/misc/spruce/default.nix
index 3f5cdf3cc1fa..7c10a6ee0ca7 100644
--- a/pkgs/development/tools/misc/spruce/default.nix
+++ b/pkgs/development/tools/misc/spruce/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "spruce";
-  version = "unstable-20220210";
+  version = "unstable-2022-02-10";
 
   src = fetchFromGitHub {
     owner = "geofffranks";
