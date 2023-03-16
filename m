From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-telegram: add missing dependency on setuptools
Date: Thu, 16 Mar 2023 06:38:01 +0000
Message-ID: <221434.patch.3c0547c938a3@nixpkgs.nixlore.dev>
In-Reply-To: <221434@nixpkgs.nixlore.dev>
References: <221434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221434/commits/3c0547c938a34c05aa109406a8c1f3d13524ddf7
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mautrix-telegram/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/mautrix-telegram/default.nix b/pkgs/servers/mautrix-telegram/default.nix
index 47db76b3ca38..8c4c41567de2 100644
--- a/pkgs/servers/mautrix-telegram/default.nix
+++ b/pkgs/servers/mautrix-telegram/default.nix
@@ -45,6 +45,7 @@ python.pkgs.buildPythonPackage rec {
     tulir-telethon
     asyncpg
     mako
+    setuptools
     # speedups
     cryptg
     aiodns
