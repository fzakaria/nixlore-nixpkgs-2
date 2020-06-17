From: "Wael Nasreddine" <wael.nasreddine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Wed, 17 Jun 2020 17:06:23 +0000
Message-ID: <90682.patch.d6d8e7b6b9be@nixpkgs.nixlore.dev>
In-Reply-To: <90682@nixpkgs.nixlore.dev>
References: <90682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90682/commits/d6d8e7b6b9be2b676f02c44a295f265fbd45e2f1
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jon <jonringer@users.noreply.github.com>
---
 pkgs/development/tools/go-swagger/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/go-swagger/default.nix b/pkgs/development/tools/go-swagger/default.nix
index 8d37e9332138..e2a0402348a1 100644
--- a/pkgs/development/tools/go-swagger/default.nix
+++ b/pkgs/development/tools/go-swagger/default.nix
@@ -13,10 +13,10 @@ buildGoModule rec {
 
   vendorSha256 = "020z4izc8i4yhbbr8h2fn8bqbis9q9yfcrjnixd6rsiayw1brh4p";
 
-  subPackages = ["cmd/swagger"];
+  subPackages = [ "cmd/swagger" ];
 
   meta = with lib; {
-    description = "Golang implementation of Swagger 2.0, representation of your RESTful API.";
+    description = "Golang implementation of Swagger 2.0, representation of your RESTful API";
     homepage = "https://github.com/go-swagger/go-swagger";
     license = licenses.asl20;
     maintainers = with maintainers; [ kalbasit ];
