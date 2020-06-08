From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minio: 2020-05-01T22-19-14Z -> 2020-06-03T22-13-49Z
Date: Mon, 08 Jun 2020 22:03:49 +0000
Message-ID: <89849.patch.8af0a11e1b07@nixpkgs.nixlore.dev>
In-Reply-To: <89849@nixpkgs.nixlore.dev>
References: <89849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89849/commits/8af0a11e1b0784dafc328454263fa57fdf68a457
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/minio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
index 9f9796b3a5e6..31a46a211e8d 100644
--- a/pkgs/servers/minio/default.nix
+++ b/pkgs/servers/minio/default.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "minio";
-  version = "2020-05-01T22-19-14Z";
+  version = "2020-06-03T22-13-49Z";
 
   src = fetchFromGitHub {
     owner = "minio";
     repo = "minio";
     rev = "RELEASE.${version}";
-    sha256 = "0yyq5j82rcl8yhn2jg8sjfxii6kzbrbmxvb05yiwv7p0q42ag5rn";
+    sha256 = "0rhnas8yc332q4k01npfwx9yk4hkckwyzpzkf1bxl2vcckn0bbv9";
   };
 
-  vendorSha256 = "15yx5nkyf424v42glg3cx0gkqckdfv1xn25570s9cwf8zid0zlxd";
+  vendorSha256 = "1f8vk0bip5gjhci26yy04lmnxxn0jm1hvyzzja6lqgfc02hz1rfx";
 
   subPackages = [ "." ];
 
