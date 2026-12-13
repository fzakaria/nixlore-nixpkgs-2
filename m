From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/80] rogitproxy: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:54 +0000
Message-ID: <601985.patch.49d829d183ed@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/49d829d183ed71b003921a686d72c00c6ed8c682
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogitproxy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ro/rogitproxy/package.nix b/pkgs/by-name/ro/rogitproxy/package.nix
index e569bfbd7d5f..dfb34b8d81cd 100644
--- a/pkgs/by-name/ro/rogitproxy/package.nix
+++ b/pkgs/by-name/ro/rogitproxy/package.nix
@@ -21,6 +21,8 @@ buildGoModule {
 
   vendorHash = "sha256-3jWwr4mnd5IkAYMQnpbKvRPt9cSWqXW9pZI8N32IM0c=";
 
+  __darwinAllowLocalNetworking = true;
+
   nativeCheckInputs = [
     gitMinimal
     openssh
