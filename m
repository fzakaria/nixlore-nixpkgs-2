From: =?utf-8?q?=C4=B0lkecan_Bozdo=C4=9Fan?= <ilkecan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] restate: enable structuredAttrs
Date: Sun, 13 Dec 2026 17:54:08 +0000
Message-ID: <601949.patch.ce3cba673055@nixpkgs.nixlore.dev>
In-Reply-To: <601949@nixpkgs.nixlore.dev>
References: <601949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601949/commits/ce3cba67305544addeeca3b89b07426d1d736e3b
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index a29ae7656ada..1c2520fd190f 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -41,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-vE91IfxBA5PtoGAijzslpYrg5+MHR+mK4rm+e/3Grkw=";
 
+  __structuredAttrs = true;
+
   env = {
     PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
