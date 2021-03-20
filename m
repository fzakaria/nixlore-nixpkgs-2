From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant: enable flunearyou tests
Date: Sat, 20 Mar 2021 23:06:41 +0000
Message-ID: <117075.patch.d6f7f8a30c01@nixpkgs.nixlore.dev>
In-Reply-To: <117075@nixpkgs.nixlore.dev>
References: <117075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117075/commits/d6f7f8a30c01988c09b2cdd2989c85af190c304c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index dc61317876b0..a5eb335b7137 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -194,6 +194,7 @@ in with py.pkgs; buildPythonApplication rec {
     "file"
     "filesize"
     "filter"
+    "flunearyou"
     "flux"
     "folder"
     "folder_watcher"
