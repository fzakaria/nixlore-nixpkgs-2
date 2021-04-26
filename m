From: "Denis Evsyukov" <denis@evsyukov.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [~] disablede to disabled
Date: Mon, 26 Apr 2021 20:25:02 +0000
Message-ID: <120784.patch.85ae2a0acab4@nixpkgs.nixlore.dev>
In-Reply-To: <120784@nixpkgs.nixlore.dev>
References: <120784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120784/commits/85ae2a0acab456d01b0fcdb535ca70316225dc96
X-GitHub-Login: juev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is typo, and should be corrected
---
 pkgs/top-level/python2-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python2-packages.nix b/pkgs/top-level/python2-packages.nix
index 474d3c2f9510..74a15bb7ac7c 100644
--- a/pkgs/top-level/python2-packages.nix
+++ b/pkgs/top-level/python2-packages.nix
@@ -638,7 +638,7 @@ with self; with super; {
 
   yt = callPackage ../development/python-modules/yt { };
 
-  zeek = disablede super.zeek;
+  zeek = disabled super.zeek;
 
   zbase32 = callPackage ../development/python-modules/zbase32 { };
 
