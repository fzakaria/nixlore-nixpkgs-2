From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] unfs3: add meta.{changelog,mainProgram}
Date: Thu, 21 Jul 2022 07:58:42 +0000
Message-ID: <182309.patch.7fa0b2522adf@nixpkgs.nixlore.dev>
In-Reply-To: <182309@nixpkgs.nixlore.dev>
References: <182309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182309/commits/7fa0b2522adf9aef2b038778ac72ba8e04d8effb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unfs3/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/unfs3/default.nix b/pkgs/servers/unfs3/default.nix
index 335466e7f03d..5417a14985ea 100644
--- a/pkgs/servers/unfs3/default.nix
+++ b/pkgs/servers/unfs3/default.nix
@@ -42,6 +42,8 @@ stdenv.mkDerivation rec {
     # whoever controls the old URL approves of the "unfs3" github
     # account.
     homepage = "https://unfs3.github.io/";
+    changelog = "https://raw.githubusercontent.com/unfs3/unfs3/unfs3-${version}/NEWS";
+    mainProgram = "unfsd";
 
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
