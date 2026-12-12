From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] hd-idle: enable structuredAttrs
Date: Sat, 12 Dec 2026 23:09:53 +0000
Message-ID: <601582.patch.7842e9cec246@nixpkgs.nixlore.dev>
In-Reply-To: <601582@nixpkgs.nixlore.dev>
References: <601582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601582/commits/7842e9cec24631915f5e7a9fd25268a17c3ec8f1
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hd-idle/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hd/hd-idle/package.nix b/pkgs/by-name/hd/hd-idle/package.nix
index 54b65cfe74bd..91d966990de0 100644
--- a/pkgs/by-name/hd/hd-idle/package.nix
+++ b/pkgs/by-name/hd/hd-idle/package.nix
@@ -19,6 +19,7 @@ buildGoModule (finalAttrs: {
   vendorHash = null;
 
   nativeBuildInputs = [ installShellFiles ];
+  __structuredAttrs = true;
 
   postInstall = ''
     installManPage debian/hd-idle.8
