From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/42] curl-unix-socket.src: fix sha256
Date: Mon, 03 Jan 2022 20:17:03 +0000
Message-ID: <153386.patch.d111c521d414@nixpkgs.nixlore.dev>
In-Reply-To: <153386@nixpkgs.nixlore.dev>
References: <153386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153386/commits/d111c521d414a0ae8598b7575557a15c51bd24d0
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/curl-unix-socket/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/curl-unix-socket/default.nix b/pkgs/tools/networking/curl-unix-socket/default.nix
index 3366001042d7..358ed1d3c457 100644
--- a/pkgs/tools/networking/curl-unix-socket/default.nix
+++ b/pkgs/tools/networking/curl-unix-socket/default.nix
@@ -8,7 +8,7 @@ buildGoPackage rec {
     owner = "Soulou";
     repo = "curl-unix-socket";
     rev = "a7da90b01ed43e8c0d606f760c9da82f8e3ed307";
-    sha256 = "1ynrrav90y3dhk8jq2fxm3jswj5nvrffwslgykj429hk6n0czb3d";
+    sha256 = "sha256-m4QfC37JoiVHUjlJxjV6Dpqtt14dJDLA5I72NhQpBFw=";
   };
 
   goPackagePath = "github.com/Soulou/curl-unix-socket";
