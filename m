From: "Ulrik Strid" <ulrik.strid@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] davinci-resolve: unbreak
Date: Sat, 02 Apr 2022 06:21:50 +0000
Message-ID: <166907.patch.cd8af3ad0ad8@nixpkgs.nixlore.dev>
In-Reply-To: <166907@nixpkgs.nixlore.dev>
References: <166907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166907/commits/cd8af3ad0ad8cfb2941928b07fc671435288ddc3
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/davinci-resolve/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/video/davinci-resolve/default.nix b/pkgs/applications/video/davinci-resolve/default.nix
index 289fcdad5227..5a3e76ffcaf5 100644
--- a/pkgs/applications/video/davinci-resolve/default.nix
+++ b/pkgs/applications/video/davinci-resolve/default.nix
@@ -16,6 +16,7 @@
 , xkeyboard_config
 , glib
 , libarchive
+, python
 }:
 
 let
