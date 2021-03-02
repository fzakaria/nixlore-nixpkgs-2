From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gitRepo: Remove myself as maintainer
Date: Tue, 02 Mar 2021 12:14:29 +0000
Message-ID: <114835.patch.f17f6ecca07e@nixpkgs.nixlore.dev>
In-Reply-To: <114835@nixpkgs.nixlore.dev>
References: <114835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114835/commits/f17f6ecca07e08fd0e4c638da45b5f292cc72f33
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use "repo" anymore (actually for quite some time) and it would
be nice to find a new maintainer (updates are somewhat frequent but we
only package the "repo launcher" so we probably don't need most of them
and e.g. nix-update can automate updates).
---
 pkgs/applications/version-management/git-repo/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/version-management/git-repo/default.nix b/pkgs/applications/version-management/git-repo/default.nix
index f0d4ef664c0a..0c56f62c2a90 100644
--- a/pkgs/applications/version-management/git-repo/default.nix
+++ b/pkgs/applications/version-management/git-repo/default.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://android.googlesource.com/tools/repo";
     license = licenses.asl20;
-    maintainers = [ maintainers.primeos ];
     platforms = platforms.unix;
   };
 }
