From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/80] izrss: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:57:26 +0000
Message-ID: <601985.patch.4ac9be18ffba@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/4ac9be18ffba8cd9a7f763883de6ea3cc8245653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/iz/izrss/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/iz/izrss/package.nix b/pkgs/by-name/iz/izrss/package.nix
index 313b64e1045f..5df6eb2956ad 100644
--- a/pkgs/by-name/iz/izrss/package.nix
+++ b/pkgs/by-name/iz/izrss/package.nix
@@ -22,6 +22,8 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-PVrdIpyNF9FwnG1jmBQPdE/CHxGZGUSbNTPeo7uWvvw=";
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "RSS feed reader for the terminal written in Go";
     changelog = "https://github.com/isabelroses/izrss/releases/v${finalAttrs.version}";
