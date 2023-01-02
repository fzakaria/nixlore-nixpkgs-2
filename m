From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rubyPackages.loofah: 2.19.0 -> 2.19.1
Date: Mon, 02 Jan 2023 13:20:32 +0000
Message-ID: <208756.patch.7a8525fa332d@nixpkgs.nixlore.dev>
In-Reply-To: <208756@nixpkgs.nixlore.dev>
References: <208756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208756/commits/7a8525fa332df011c24ab0903884fe0d75537e61
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-23514, CVE-2022-23515 and CVE-2022-23516.

https://github.com/flavorjones/loofah/releases/tag/v2.19.1
(cherry picked from commit 2fd154b9f69e647ff23aa0c510f060f6e4f7c3ca)
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index 2b5d1349d177..dbc46162f473 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -1847,10 +1847,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1fpyk1965py77al7iadkn5dibwgvybknkr7r8bii2dj73wvr29rh";
+      sha256 = "sha256-bGRp797+NJYBAACjRvnTv3EOEaxGYeNTz1aFIyb7ECM=";
       type = "gem";
     };
-    version = "2.19.0";
+    version = "2.19.1";
   };
   mab = {
     groups = ["default"];
