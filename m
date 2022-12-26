From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] legitify: add changelog to meta
Date: Mon, 26 Dec 2022 17:53:57 +0000
Message-ID: <207849.patch.ea39e3312f44@nixpkgs.nixlore.dev>
In-Reply-To: <207849@nixpkgs.nixlore.dev>
References: <207849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207849/commits/ea39e3312f4493cc2a0ac39f8e67fba6b207925b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/legitify/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/legitify/default.nix b/pkgs/development/tools/legitify/default.nix
index ab808fcc61c6..8a6e9387fed3 100644
--- a/pkgs/development/tools/legitify/default.nix
+++ b/pkgs/development/tools/legitify/default.nix
@@ -25,6 +25,7 @@ buildGoModule rec {
   meta = with lib; {
     description = "Tool to detect and remediate misconfigurations and security risks of GitHub assets";
     homepage = "https://github.com/Legit-Labs/legitify";
+    changelog = "https://github.com/Legit-Labs/legitify/releases/tag/v${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
