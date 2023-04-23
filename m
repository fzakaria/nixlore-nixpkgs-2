From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] offlineimap: remove optional insecure kerberos dependency
Date: Sun, 23 Apr 2023 10:53:29 +0000
Message-ID: <227773.patch.71d047ba0ba8@nixpkgs.nixlore.dev>
In-Reply-To: <227773@nixpkgs.nixlore.dev>
References: <227773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227773/commits/71d047ba0ba8a6275a14a71b0fbe7266c66681b0
X-GitHub-Login: everlanes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was marked insecure in c8dbbe5c3236dbc5445b31c69e5bf8251f172c0d
because of https://github.com/apple/ccs-pykerberos/issues/31

(cherry picked from commit 5fec5ebf378850c794ddc1406c8aa6bae39a9838)
---
 pkgs/tools/networking/offlineimap/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
index 98aabadf6da3..aa9c588e2531 100644
--- a/pkgs/tools/networking/offlineimap/default.nix
+++ b/pkgs/tools/networking/offlineimap/default.nix
@@ -32,7 +32,6 @@ python3.pkgs.buildPythonApplication rec {
     certifi
     distro
     imaplib2
-    kerberos
     pysocks
     rfc6555
     urllib3
