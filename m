From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nmap-formatter: add changelog to meta
Date: Tue, 22 Nov 2022 18:57:36 +0000
Message-ID: <202389.patch.ee53f65f0598@nixpkgs.nixlore.dev>
In-Reply-To: <202389@nixpkgs.nixlore.dev>
References: <202389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202389/commits/ee53f65f0598a7e721c71ff2e34da591241a3629
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/nmap-formatter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/security/nmap-formatter/default.nix b/pkgs/tools/security/nmap-formatter/default.nix
index eab00dba4cd9..ecb8d1724ccc 100644
--- a/pkgs/tools/security/nmap-formatter/default.nix
+++ b/pkgs/tools/security/nmap-formatter/default.nix
@@ -19,6 +19,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool that allows you to convert nmap output";
     homepage = "https://github.com/vdjagilev/nmap-formatter";
+    changelog = "https://github.com/vdjagilev/nmap-formatter/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
