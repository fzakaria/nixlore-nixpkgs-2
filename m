From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] fmt: fmt_7 -> fmt_9
Date: Tue, 03 Jan 2023 03:02:42 +0000
Message-ID: <208834.patch.2dbb06e267e5@nixpkgs.nixlore.dev>
In-Reply-To: <208834@nixpkgs.nixlore.dev>
References: <208834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208834/commits/2dbb06e267e5b4e657ca71df8363cc0ab3396423
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the default fmt alias from fmt_7 to fmt_9 (i.e. the latest).

Follow-up on PR #187482 (56603378ba3fa9877ad69e2bf8c55709e061fdfd).
---
 pkgs/top-level/all-packages.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 649e19e17661..dd146107354f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19473,8 +19473,7 @@ with pkgs;
 
   inherit (callPackages ../development/libraries/fmt { }) fmt_7 fmt_8 fmt_9;
 
-  fmt = fmt_7;
-  fmt_latest = fmt_9;
+  fmt = fmt_9;
 
   fplll = callPackage ../development/libraries/fplll {};
   fplll_20160331 = callPackage ../development/libraries/fplll/20160331.nix {};
