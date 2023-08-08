From: "Eelco Dolstra" <edolstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] nixVersions.nix_2_15: 2.15.1 -> 2.15.2
Date: Tue, 08 Aug 2023 07:09:54 +0000
Message-ID: <247870.patch.399252962be9@nixpkgs.nixlore.dev>
In-Reply-To: <247870@nixpkgs.nixlore.dev>
References: <247870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247870/commits/399252962be9ea91c8307206635c7c9361fcd4c6
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 1482931bf4dc..a6f0ac7be39e 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -177,8 +177,8 @@ in lib.makeExtensible (self: ({
   };
 
   nix_2_15 = common {
-    version = "2.15.1";
-    hash = "sha256-o7bxsNeq2LF6/dTl+lT2k50bSItkID80/uoZYVtlxro=";
+    version = "2.15.2";
+    hash = "sha256-0BxVsvp4JfliYu4EdpZ/zPYOt9Qn5w9Ix5r0sagZZ7o=";
   };
 
   nix_2_16 = common {
