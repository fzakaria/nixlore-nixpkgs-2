From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] coldsnap: maintained by Determinate Systems
Date: Mon, 24 Oct 2022 14:27:40 +0000
Message-ID: <197570.patch.a95a0cb10c8c@nixpkgs.nixlore.dev>
In-Reply-To: <197570@nixpkgs.nixlore.dev>
References: <197570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197570/commits/a95a0cb10c8cbdd9553260413a8a63feaa7c0a4a
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/coldsnap/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/admin/coldsnap/default.nix b/pkgs/tools/admin/coldsnap/default.nix
index cf29d3a790f5..3717550846c2 100644
--- a/pkgs/tools/admin/coldsnap/default.nix
+++ b/pkgs/tools/admin/coldsnap/default.nix
@@ -27,6 +27,6 @@ rustPlatform.buildRustPackage rec {
     description = "A command line interface for Amazon EBS snapshots";
     changelog = "https://github.com/awslabs/coldsnap/blob/${src.rev}/CHANGELOG.md";
     license = licenses.apsl20;
-    maintainers = with maintainers; [ hoverbear ];
+    maintainers = teams.determinatesystems.members;
   };
 }
