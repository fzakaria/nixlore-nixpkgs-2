From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] snis-assets: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:15:04 +0000
Message-ID: <601775.patch.48175a71fa3a@nixpkgs.nixlore.dev>
In-Reply-To: <601775@nixpkgs.nixlore.dev>
References: <601775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601775/commits/48175a71fa3a05a06ea5ca86064239e08d6e02cf
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snis-assets/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sn/snis-assets/package.nix b/pkgs/by-name/sn/snis-assets/package.nix
index 90b048845bea..17764350b40b 100644
--- a/pkgs/by-name/sn/snis-assets/package.nix
+++ b/pkgs/by-name/sn/snis-assets/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
     tag = finalAttrs.version;
     hash = "sha256-ygLMOtZ6z8HNW6Ct+oNlFq6t5gBr07fpa66UmqWBvh0=";
   };
+  strictDeps = true;
+  __structuredAttrs = true;
 
   dontConfigure = true;
   dontBuild = true;
