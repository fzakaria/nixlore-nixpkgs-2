From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] offlineimap: remove optional insecure kerberos dependency
Date: Thu, 23 Jun 2022 13:19:25 +0000
Message-ID: <178728.patch.5fec5ebf3788@nixpkgs.nixlore.dev>
In-Reply-To: <178728@nixpkgs.nixlore.dev>
References: <178728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178728/commits/5fec5ebf378850c794ddc1406c8aa6bae39a9838
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

was marked insecure in c8dbbe5c3236dbc5445b31c69e5bf8251f172c0d
because of https://github.com/apple/ccs-pykerberos/issues/31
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
