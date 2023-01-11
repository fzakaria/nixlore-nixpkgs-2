From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] rubyPackages.rails-html-sanitizer: 1.4.3 -> 1.4.4
Date: Wed, 11 Jan 2023 12:03:49 +0000
Message-ID: <210192.patch.baeb8f89f72c@nixpkgs.nixlore.dev>
In-Reply-To: <210192@nixpkgs.nixlore.dev>
References: <210192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210192/commits/baeb8f89f72c5f9420b2496c7a5b69702275d280
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2022-23517, CVE-2022-23518, CVE-2022-23519 and CVE-2022-23520.

https://github.com/rails/rails-html-sanitizer/releases/tag/v1.4.4
(cherry picked from commit c8980dbb3edf5312e932f0c1a2d54c001cc364f6)
---
 pkgs/top-level/ruby-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/ruby-packages.nix b/pkgs/top-level/ruby-packages.nix
index d702c04dac15..2b5d1349d177 100644
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2442,10 +2442,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1mj0b7ay10a2fgwj70kjw7mlyrp7a5la8lx8zmwhy40bkansdfrf";
+      sha256 = "sha256-iV0Mh6K2YjiR6FwdUHx/FqzaTnfZRpL1N981unE5i9U=";
       type = "gem";
     };
-    version = "1.4.3";
+    version = "1.4.4";
   };
   rainbow = {
     groups = ["default"];
