From: "malvex" <15851033+malvex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: add pysocks dependency
Date: Tue, 05 Sep 2023 22:06:46 +0000
Message-ID: <253528.patch.91a60adfb75d@nixpkgs.nixlore.dev>
In-Reply-To: <253528@nixpkgs.nixlore.dev>
References: <253528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253528/commits/91a60adfb75d5d7eb36369ad897314e8fb91fe88
X-GitHub-Login: malvex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-telegram/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 6caff9c3e3d05..31d746ef66343 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -60,6 +60,8 @@ python.pkgs.buildPythonPackage rec {
     prometheus-client
     # sqlite
     aiosqlite
+    # proxy support
+    pysocks
   ] ++ lib.optionals withE2BE [
     # e2be
     python-olm
