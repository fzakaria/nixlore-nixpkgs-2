From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/80] tlsrouter: allow local networking on darwin
Date: Sun, 13 Dec 2026 19:58:00 +0000
Message-ID: <601985.patch.008a361f57a2@nixpkgs.nixlore.dev>
In-Reply-To: <601985@nixpkgs.nixlore.dev>
References: <601985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601985/commits/008a361f57a2e8bcae12d107bfc88dfc725cda8c
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlsrouter/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/tl/tlsrouter/package.nix b/pkgs/by-name/tl/tlsrouter/package.nix
index 351d2db1b271..aa9f085fef9b 100644
--- a/pkgs/by-name/tl/tlsrouter/package.nix
+++ b/pkgs/by-name/tl/tlsrouter/package.nix
@@ -24,6 +24,8 @@ buildGoModule {
 
   __structuredAttrs = true;
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "TLSRouter is a TLS proxy that routes connections to backends based on the TLS SNI (Server Name Indication) of the TLS handshake";
     homepage = "https://github.com/inetaf/tcpproxy";
