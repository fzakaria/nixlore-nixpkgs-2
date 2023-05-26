From: "Woze Parrot" <wozeparrot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seaweedfs: 3.50 -> 3.51
Date: Fri, 26 May 2023 01:18:54 +0000
Message-ID: <234107.patch.f93eafaa8257@nixpkgs.nixlore.dev>
In-Reply-To: <234107@nixpkgs.nixlore.dev>
References: <234107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234107/commits/f93eafaa8257c179fc40a1441edecc69a0ddf19a
X-GitHub-Login: wozeparrot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/seaweedfs/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/seaweedfs/default.nix b/pkgs/applications/networking/seaweedfs/default.nix
index a36a1d69c781..af2f8305b821 100644
--- a/pkgs/applications/networking/seaweedfs/default.nix
+++ b/pkgs/applications/networking/seaweedfs/default.nix
@@ -7,16 +7,16 @@
 
 buildGoModule rec {
   pname = "seaweedfs";
-  version = "3.50";
+  version = "3.51";
 
   src = fetchFromGitHub {
     owner = "seaweedfs";
     repo = "seaweedfs";
-    rev = "9204ee2d2dfd421753dad9fcc80c2b5ce3ea5326";
-    hash = "sha256-ahCe2tutRhhbGQyytgR+0i+Tdh/2mU6L8e7G9DNIII4=";
+    rev = version;
+    hash = "sha256-+5eni4i3LoPE0+Qzw4f6I//y5MzGxgj3NrT7YtYs/Fw=";
   };
 
-  vendorHash = "sha256-JkKJ0WFtaKSoBukE0XhN6dhE9+5Ny1kSIoh0GpALAKk=";
+  vendorHash = "sha256-LeWI5wbq06sBhAf5gqK8Zr8nmB9W1tDUUqF1HeZa1SM=";
 
   subPackages = [ "weed" ];
 
