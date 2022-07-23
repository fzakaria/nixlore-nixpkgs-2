From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perlPackages.Tirex: add HTTPDaemon dependency
Date: Sat, 23 Jul 2022 12:21:39 +0000
Message-ID: <182574.patch.bc2217812907@nixpkgs.nixlore.dev>
In-Reply-To: <182574@nixpkgs.nixlore.dev>
References: <182574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182574/commits/bc2217812907cf591af1b75cf3dfc0cedafd0059
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/perl-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 32a324579a7a..3e5ac9f0c036 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -24458,6 +24458,7 @@ let
       IPCShareLite
       JSON
       LWP
+      HTTPDaemon
       pkgs.cairo
       pkgs.mapnik
       pkgs.zlib
