From: "Pablo Ovelleiro Corral" <github@pablo.tools>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/office/zk/default.nix
Date: Tue, 26 Oct 2021 14:05:30 +0000
Message-ID: <143020.patch.e748f6762d14@nixpkgs.nixlore.dev>
In-Reply-To: <143020@nixpkgs.nixlore.dev>
References: <143020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143020/commits/e748f6762d14852a27ab6245d1d021762efc032b
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/office/zk/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/office/zk/default.nix b/pkgs/applications/office/zk/default.nix
index 630f35ab4f52..025769250a68 100644
--- a/pkgs/applications/office/zk/default.nix
+++ b/pkgs/applications/office/zk/default.nix
@@ -4,9 +4,6 @@ buildGoModule rec {
   pname = "zk";
   version = "0.7.0";
 
-  vendorSha256 = "sha256-m7QGv8Vx776TsN7QHXtO+yl3U1D573UMZVyg1B4UeIk=";
-
-  doCheck = false;
 
   src = fetchFromGitHub {
     owner = "mickael-menu";
@@ -15,6 +12,10 @@ buildGoModule rec {
     sha256 = "sha256-C3/V4v8lH4F3S51egEw5d51AI0n5xzBQjwhrI64FEGA=";
   };
 
+  vendorSha256 = "sha256-m7QGv8Vx776TsN7QHXtO+yl3U1D573UMZVyg1B4UeIk=";
+
+  doCheck = false;
+
   buildInputs = [ icu ];
 
   CGO_ENABLED = 1;
