From: "Andrew Bueide" <andrew@abueide.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Undo extraneous godot package change
Date: Sun, 27 Jun 2021 06:27:19 +0000
Message-ID: <128279.patch.e42e58788de3@nixpkgs.nixlore.dev>
In-Reply-To: <128279@nixpkgs.nixlore.dev>
References: <128279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128279/commits/e42e58788de39a1b630cfabb6036e822320f805b
X-GitHub-Login: abueide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/pkg_config_additions.patch | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/godot/pkg_config_additions.patch b/pkgs/development/tools/godot/pkg_config_additions.patch
index c99eb52437d2..f5ab667f1808 100644
--- a/pkgs/development/tools/godot/pkg_config_additions.patch
+++ b/pkgs/development/tools/godot/pkg_config_additions.patch
@@ -1,4 +1,5 @@
 diff --git a/platform/x11/detect.py b/platform/x11/detect.py
+index 91652aad55..d12389f9f2 100644
 --- a/platform/x11/detect.py
 +++ b/platform/x11/detect.py
 @@ -218,6 +218,11 @@ def configure(env):
