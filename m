From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/80] honeycomb-refinery: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:24 +0000
Message-ID: <601985.patch.4e120231104a@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/4e120231104a3acd9bdbf1dd326126d4e245100c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/honeycomb-refinery/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ho/honeycomb-refinery/package.nix b/pkgs/by-name/ho/honeycomb-refinery/package.nix
index 1729e845d5da..3e73cf2182d6 100644
--- a/pkgs/by-name/ho/honeycomb-refinery/package.nix
+++ b/pkgs/by-name/ho/honeycomb-refinery/package.nix
@@ -39,6 +39,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-34iw4RCdKwBp8TRFNcdO6No0AfR8InUGKhTeclDqido=";
 
+  __darwinAllowLocalNetworking = true;
+
   doCheck = true;
 
   nativeInstallCheckInputs = [ versionCheckHook ];
