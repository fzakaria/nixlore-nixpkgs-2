From: "Stig Palmquist" <stig@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perldevel: 5.33.6 -> 5.33.7
Date: Thu, 18 Mar 2021 11:16:53 +0000
Message-ID: <116737.patch.b562bae92d47@nixpkgs.nixlore.dev>
In-Reply-To: <116737@nixpkgs.nixlore.dev>
References: <116737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116737/commits/b562bae92d474ca6df4e7024c0fde84dc3273725
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/perl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
index 6496bc978864..917e3c9fc1a7 100644
--- a/pkgs/development/interpreters/perl/default.nix
+++ b/pkgs/development/interpreters/perl/default.nix
@@ -208,7 +208,7 @@ in {
   perldevel = common {
     perl = pkgs.perldevel;
     buildPerl = buildPackages.perldevel;
-    version = "5.33.6";
-    sha256 = "1fx6b2q7wzd0xwy7qkmkvd5bdm09d3zfnynrb6afl9ghd8ww56fv";
+    version = "5.33.7";
+    sha256 = "17m2dsqzn6474smz8k4qg2gc6fpjj8yjvsh46iidk6c2k2cihdf5";
   };
 }
