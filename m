From: "Jakob Hagl" <jakob.hagl@hellothere.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/14] Add nzyme to the list
Date: Wed, 13 Oct 2021 10:01:33 +0000
Message-ID: <141480.patch.01feecf6a0bc@nixpkgs.nixlore.dev>
In-Reply-To: <141480@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480/commits/01feecf6a0bc4e7d31e9d99dafd653d0949b57c1
X-GitHub-Login: Jakobu5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3087a4729844..dbbb9e5b5cca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7903,6 +7903,8 @@ with pkgs;
     # https://github.com/theotherp/nzbhydra2/#how-to-run
     jre = openjdk11;
   };
+  
+  nzyme = callPackage ../servers/web-apps/nzyme { };
 
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
 
