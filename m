From: "Georg Haas" <hax404foogit@hax404.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jool: 4.0.5 -> 4.0.9
Date: Sun, 07 Jun 2020 18:12:43 +0000
Message-ID: <89756.patch.90057c5be00e@nixpkgs.nixlore.dev>
In-Reply-To: <89756@nixpkgs.nixlore.dev>
References: <89756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89756/commits/90057c5be00e1a4eb31724f2d724137ace616617
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a8ee561b0f2f9d5676a83dfe274985b052343907)
---
 pkgs/os-specific/linux/jool/source.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/jool/source.nix b/pkgs/os-specific/linux/jool/source.nix
index 9e8de46edba7..abf7b0dac45f 100644
--- a/pkgs/os-specific/linux/jool/source.nix
+++ b/pkgs/os-specific/linux/jool/source.nix
@@ -1,11 +1,11 @@
 { fetchFromGitHub }:
 
 rec {
-  version = "4.0.5";
+  version = "4.0.9";
   src = fetchFromGitHub {
     owner = "NICMx";
     repo = "Jool";
     rev = "v${version}";
-    sha256 = "0zfda8mbcg4mgg39shxdx5n2bq6zi9w3v8bcx03b3dp09lmq45y3";
+    sha256 = "0zhdpk1sbsv1iyr9rvj94wk853684avz3zzn4cv2k4254d7n25m7";
   };
 }
