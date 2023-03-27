From: "mcnesium" <git@mcnesium.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove obsolete urllib3
Date: Mon, 27 Mar 2023 11:22:26 +0000
Message-ID: <223371.patch.cbbac6bb7d55@nixpkgs.nixlore.dev>
In-Reply-To: <223371@nixpkgs.nixlore.dev>
References: <223371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223371/commits/cbbac6bb7d5583e358b6e823fee9df1c1e693641
X-GitHub-Login: mcnesium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/matrix-commander/default.nix  | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
index da4184ed8c1f..a9e27186feb7 100644
--- a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
+++ b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
@@ -7,7 +7,6 @@
 , python-magic
 , markdown
 , pillow
-, urllib3
 , aiofiles
 , notify2
 , dbus-python
@@ -45,7 +44,6 @@ buildPythonApplication rec {
     python-magic
     markdown
     pillow
-    urllib3
     aiofiles
     notify2
     dbus-python
