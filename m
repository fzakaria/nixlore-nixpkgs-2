From: "Christian Simon" <simon@swine.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] containerd: 1.4.3 -> 1.4.6
Date: Fri, 21 May 2021 14:35:06 +0000
Message-ID: <123899.patch.c0245feb1194@nixpkgs.nixlore.dev>
In-Reply-To: <123899@nixpkgs.nixlore.dev>
References: <123899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123899/commits/c0245feb1194a5677748008cd1b35d05c8acfe8f
X-GitHub-Login: simonswine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sixth patch release for containerd 1.4 is a security release to
update runc for CVE-2021-30465

Signed-off-by: Christian Simon <simon@swine.de>
---
 pkgs/applications/virtualization/containerd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
index e389fd782db0..d83343f5e445 100644
--- a/pkgs/applications/virtualization/containerd/default.nix
+++ b/pkgs/applications/virtualization/containerd/default.nix
@@ -4,15 +4,15 @@ with lib;
 
 buildGoPackage rec {
   pname = "containerd";
-  version = "1.4.3";
+  version = "1.4.6";
   # git commit for the above version's tag
-  commit = "269548fa27e0089a8b8278fc4fc781d7f65a939b";
+  commit = "d71fcd7d8303cbf684402823e425e9dd2e99285d";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "containerd";
     rev = "v${version}";
-    sha256 = "09xvhjg5f8h90w1y94kqqnqzhbhd62dcdd9wb9sdqakisjk6zrl0";
+    sha256 = "1an4gzg7fz24nq7vb3k8ddv5r0s98x88mz0z67197brsmi4pwy58";
   };
 
   goPackagePath = "github.com/containerd/containerd";
