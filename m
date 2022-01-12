From: "Yurii Matsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teleport: 6.1.3 -> 6.2.26
Date: Wed, 12 Jan 2022 09:37:36 +0000
Message-ID: <154727.patch.8b19b9385905@nixpkgs.nixlore.dev>
In-Reply-To: <154727@nixpkgs.nixlore.dev>
References: <154727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154727/commits/8b19b9385905ac8a7483fe4bb412d675aca3c772
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/teleport/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
index 348681799a69..be8b484e4d71 100644
--- a/pkgs/servers/teleport/default.nix
+++ b/pkgs/servers/teleport/default.nix
@@ -4,21 +4,21 @@ let
   webassets = fetchFromGitHub {
     owner = "gravitational";
     repo = "webassets";
-    rev = "cf396f868aebb8ba654ea2398c25f033181e7114";
-    sha256 = "sha256-12jkpWl/kL0ttRHtxyDnKjYAZNrheEGQF8HEGSXvvAk=";
+    rev = "9cd2cf3c4c6b5063e3032c156c01b1b5a708ca1c";
+    sha256 = "sha256-D6OH4E4g8e/dsbLliE0wuZjyEV+xZh3XbN2HHCv5rnY=";
   };
 in
 
 buildGoModule rec {
   pname = "teleport";
-  version = "6.1.3";
+  version = "6.2.26";
 
   # This repo has a private submodule "e" which fetchgit cannot handle without failing.
   src = fetchFromGitHub {
     owner = "gravitational";
     repo = "teleport";
     rev = "v${version}";
-    sha256 = "sha256-kb7qRPZKXDY0Qy3/72epAGaN2FCOO/XAN8lOoUYkoM0=";
+    sha256 = "sha256-2k/OgJEAwqd7ZmdJYp6hdramsuqcKNyDZ01QXliCLdo=";
   };
 
   vendorSha256 = null;
