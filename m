From: =?utf-8?q?Samuel_Gr=C3=A4fenstein?= <s@muel.gr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: fix build
Date: Sun, 06 Feb 2022 14:04:13 +0000
Message-ID: <158359.patch.157807406c96@nixpkgs.nixlore.dev>
In-Reply-To: <158359@nixpkgs.nixlore.dev>
References: <158359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158359/commits/157807406c96b0dd5f7d2ef8c42bdda75882d5f8
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 9be7d1fe7d2e..0f021b207508 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -292,7 +292,6 @@ let
       enable_hangout_services_extension = false;
       enable_js_type_check = false;
       enable_mdns = false;
-      enable_nacl_nonsfi = false;
       enable_one_click_signin = false;
       enable_reading_list = false;
       enable_remoting = false;
