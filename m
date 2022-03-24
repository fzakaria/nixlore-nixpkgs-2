From: =?utf-8?q?Fabian_Deifu=C3=9F?= <deifussfabian@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] popeye: allow to build on darwin
Date: Thu, 24 Mar 2022 23:16:07 +0000
Message-ID: <165711.patch.4a9109ff20fe@nixpkgs.nixlore.dev>
In-Reply-To: <165711@nixpkgs.nixlore.dev>
References: <165711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165711/commits/4a9109ff20fed1331f5b609c0bd7aee18544fed8
X-GitHub-Login: fabius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/popeye/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/popeye/default.nix b/pkgs/applications/networking/cluster/popeye/default.nix
index e70856ef9d90..25fa2c4adc55 100644
--- a/pkgs/applications/networking/cluster/popeye/default.nix
+++ b/pkgs/applications/networking/cluster/popeye/default.nix
@@ -32,6 +32,5 @@ buildGoModule rec {
     changelog = "https://github.com/derailed/popeye/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = [ maintainers.bryanasdev000 ];
-    platforms = platforms.linux;
   };
 }
