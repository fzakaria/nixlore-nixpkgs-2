From: "vasile luta" <elsile69@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlassian-jira: 8.10.0 -> 8.12.0
Date: Sun, 06 Sep 2020 06:49:32 +0000
Message-ID: <97279.patch.44f439fc2cb9@nixpkgs.nixlore.dev>
In-Reply-To: <97279@nixpkgs.nixlore.dev>
References: <97279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97279/commits/44f439fc2cb9f4b79161ee1627efcabcf446446a
X-GitHub-Login: basilgood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/atlassian/jira.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/atlassian/jira.nix b/pkgs/servers/atlassian/jira.nix
index 81bb6a0e5d2e..ab3746e6e0a6 100644
--- a/pkgs/servers/atlassian/jira.nix
+++ b/pkgs/servers/atlassian/jira.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "atlassian-jira";
-  version = "8.10.0";
+  version = "8.12.0";
 
   src = fetchurl {
     url = "https://product-downloads.atlassian.com/software/jira/downloads/atlassian-jira-software-${version}.tar.gz";
-    sha256 = "1l0kxh4cwqyciylbccd4vfmsvq9cr5sfd0v2gbs3lz41av79mlwa";
+    sha256 = "149yqj60b35mbvjz7jyh5a3ayh61kvwrz452s0zyb1q3pirj10xq";
   };
 
   buildPhase = ''
