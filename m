From: "tuxa" <69870860+mrtuxa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] called package
Date: Mon, 10 Apr 2023 07:51:16 +0000
Message-ID: <225550.patch.0f266c7e776e@nixpkgs.nixlore.dev>
In-Reply-To: <225550@nixpkgs.nixlore.dev>
References: <225550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225550/commits/0f266c7e776e34b2a30dd01c8539a8106d41a793
X-GitHub-Login: transgirllucy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 496faefd0c91..4b2557cd91f3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -39707,4 +39707,6 @@ with pkgs;
   duden = callPackage ../applications/misc/duden { };
 
   zf = callPackage ../tools/misc/zf { };
+
+  concord = callPackage ../development/libraries/concord { };
 }
