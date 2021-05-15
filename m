From: "Rick van Schijndel" <rol3517@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libwebsockets: 3.2.2 -> 4.2.0
Date: Sat, 15 May 2021 16:59:25 +0000
Message-ID: <123137.patch.7d0eb78bee71@nixpkgs.nixlore.dev>
In-Reply-To: <123137@nixpkgs.nixlore.dev>
References: <123137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123137/commits/7d0eb78bee718f96a13ab6520b985a3d0165343b
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a8309fbe87b..66481c5e0379 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6504,7 +6504,7 @@ in
     libwebsockets_4_0
     libwebsockets_4_1
     libwebsockets_4_2;
-  libwebsockets = libwebsockets_3_2;
+  libwebsockets = libwebsockets_4_2;
 
   licensee = callPackage ../tools/package-management/licensee { };
 
