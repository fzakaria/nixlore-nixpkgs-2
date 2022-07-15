From: "Bernardo Meurer" <bernardo@meurer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nix: 2.10.2 -> 2.10.3
Date: Fri, 15 Jul 2022 19:04:22 +0000
Message-ID: <181625.patch.5444c0dbd68d@nixpkgs.nixlore.dev>
In-Reply-To: <181625@nixpkgs.nixlore.dev>
References: <181625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181625/commits/5444c0dbd68d2dcfc0417d0b3c84c3e7f1fc2cbd
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index d7a6e4e80670..945ca1aaf77e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -66,8 +66,8 @@ in lib.makeExtensible (self: {
   };
 
   nix_2_10 = common {
-    version = "2.10.2";
-    sha256 = "sha256-/8zlkXoZEZd+LgJq5xw8h+u2STqeKLrGTARZklE3CP8=";
+    version = "2.10.3";
+    sha256 = "sha256-B9EyDUz/9tlcWwf24lwxCFmkxuPTVW7HFYvp0C4xGbc=";
     patches = [ ./patches/flaky-tests.patch ];
   };
 
