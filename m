From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cordless: use sri hash
Date: Sat, 02 Sep 2023 02:06:33 +0000
Message-ID: <252871.patch.0acb350c7fdc@nixpkgs.nixlore.dev>
In-Reply-To: <252871@nixpkgs.nixlore.dev>
References: <252871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252871/commits/0acb350c7fdc8437e2ca23b61fc8e4f16a3d5857
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/cordless/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
index 3f388f958c875..01bd4ff50e4c4 100644
--- a/pkgs/applications/networking/instant-messengers/cordless/default.nix
+++ b/pkgs/applications/networking/instant-messengers/cordless/default.nix
@@ -8,12 +8,12 @@ buildGoModule rec {
     owner = "Bios-Marcel";
     repo = pname;
     rev = version;
-    sha256 = "0avf09b73fs3wpb4fzmm6ka595aanfvp95m6xj1ccxvq8ciwpqcw";
+    hash = "sha256-nOHLI0N4d8aC7KaWdLezSpVU1DS1fkfW5UO7cVYCbis=";
   };
 
   subPackages = [ "." ];
 
-  vendorSha256 = "01anbhwgwam70dymcmvkia1xpw48658rq7wv4m7fiavxvnli6z2y";
+  vendorHash = "sha256-XnwTqd19q+hOJZsfnFExiPDbg4pzV1Z9A6cq/jhcVgU=";
 
   meta = with lib; {
     homepage = "https://github.com/Bios-Marcel/cordless";
