From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] geek-life: styling fixup
Date: Thu, 21 Oct 2021 01:19:27 +0000
Message-ID: <142438.patch.a9516491b42a@nixpkgs.nixlore.dev>
In-Reply-To: <142438@nixpkgs.nixlore.dev>
References: <142438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142438/commits/a9516491b42aca6e38c33b53500d242fce1f2184
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/geek-life/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/geek-life/default.nix b/pkgs/applications/misc/geek-life/default.nix
index cff871dddc73..331a5454e403 100644
--- a/pkgs/applications/misc/geek-life/default.nix
+++ b/pkgs/applications/misc/geek-life/default.nix
@@ -1,13 +1,13 @@
 { lib, buildGoModule, fetchFromGitHub }:
 
-buildGoModule rec{
+buildGoModule rec {
   pname = "geek-life";
   version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "ajaxray";
     repo = "geek-life";
-    rev = "0.1.2";
+    rev = version;
     sha256 = "083y2kv5vb217ghy9g2qylqgdgbjjggjj3cq454csnn3cjgq9zfh";
   };
 
