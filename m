From: "Mica" <paperdigits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/applications/video/prism/default.nix
Date: Thu, 06 May 2021 01:21:42 +0000
Message-ID: <121869.patch.a2d52443052e@nixpkgs.nixlore.dev>
In-Reply-To: <121869@nixpkgs.nixlore.dev>
References: <121869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121869/commits/a2d52443052ec6cba6453eb46f9dac01e1d8a613
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Maciej Krüger <mkg20001@gmail.com>
---
 pkgs/applications/video/prism/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/video/prism/default.nix b/pkgs/applications/video/prism/default.nix
index 0c685c9ca9b7..4929b55bf8ae 100644
--- a/pkgs/applications/video/prism/default.nix
+++ b/pkgs/applications/video/prism/default.nix
@@ -13,7 +13,7 @@ buildGoModule rec {
 
   vendorSha256 = "sha256:1mkd1s9zgzy9agy2rjjk8wfdga7nzv9cmwgiarfi4xrqzj4mbaxq";
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "An RTMP stream recaster/splitter";
     homepage = "https://github.com/muesli/prism";
     license = licenses.mit;
