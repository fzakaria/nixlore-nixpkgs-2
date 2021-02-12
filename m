From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] nixopsUnstable: remove
Date: Fri, 12 Feb 2021 16:02:31 +0000
Message-ID: <112916.patch.89f1f7c5b13c@nixpkgs.nixlore.dev>
In-Reply-To: <112916@nixpkgs.nixlore.dev>
References: <112916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112916/commits/89f1f7c5b13c78288af2fa7d4e272bbdfd81ae31
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't backport it for now since it doesn't trivially build on
release-20.09. Also, it's a bit more important to get `nixops` in a
usable state again.
---
 pkgs/top-level/all-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index efb97b2185af..2f0d6730129d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26901,8 +26901,6 @@ in
 
   nixops = callPackage ../tools/package-management/nixops { };
 
-  nixopsUnstable = lowPrio (callPackage ../applications/networking/cluster/nixops { });
-
   nixops-dns = callPackage ../tools/package-management/nixops/nixops-dns.nix { };
 
   /* Evaluate a NixOS configuration using this evaluation of Nixpkgs.
