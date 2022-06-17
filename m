From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pulumi-bin: remove trailing newline
Date: Fri, 17 Jun 2022 10:40:52 +0000
Message-ID: <178006.patch.d554e8ff4beb@nixpkgs.nixlore.dev>
In-Reply-To: <178006@nixpkgs.nixlore.dev>
References: <178006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178006/commits/d554e8ff4beba90eee4ebdb66413851fc2daa476
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/pulumi/update-pulumi-shell.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/admin/pulumi/update-pulumi-shell.nix b/pkgs/tools/admin/pulumi/update-pulumi-shell.nix
index cf69e640550d..a972b633abb0 100644
--- a/pkgs/tools/admin/pulumi/update-pulumi-shell.nix
+++ b/pkgs/tools/admin/pulumi/update-pulumi-shell.nix
@@ -5,4 +5,3 @@ mkShell {
     pkgs.gh
   ];
 }
-
