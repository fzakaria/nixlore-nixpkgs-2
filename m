From: "Colin Arnott" <colin@urandom.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] allmark: fix homepage
Date: Fri, 30 Dec 2022 00:01:24 +0000
Message-ID: <208297.patch.dd9fa84766e7@nixpkgs.nixlore.dev>
In-Reply-To: <208297@nixpkgs.nixlore.dev>
References: <208297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208297/commits/dd9fa84766e745d8a12423d258a6631eafa331c1
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The website listed on github.com currently returns a 401, so probably
best to just use the repo as the landing page.
---
 pkgs/servers/allmark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/allmark/default.nix b/pkgs/servers/allmark/default.nix
index 439e064b2aff..1e5b58dc6b19 100644
--- a/pkgs/servers/allmark/default.nix
+++ b/pkgs/servers/allmark/default.nix
@@ -19,7 +19,7 @@ buildGoPackage rec {
 
   meta = with lib; {
     description = "A cross-platform markdown web server";
-    homepage = "https://allmark.io";
+    homepage = "https://github.com/andreaskoch/allmark";
     changelog = "https://github.com/andreaskoch/allmark/-/releases/v${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ urandom ];
