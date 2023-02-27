From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] khoj: add changelog to meta
Date: Mon, 27 Feb 2023 10:49:16 +0000
Message-ID: <218594.patch.9166649c3ee4@nixpkgs.nixlore.dev>
In-Reply-To: <218594@nixpkgs.nixlore.dev>
References: <218594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218594/commits/9166649c3ee430bd9a5d20c2b62ec311ac6a4f68
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/search/khoj/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/search/khoj/default.nix b/pkgs/servers/search/khoj/default.nix
index b49be53ec207..b440b8681d5e 100644
--- a/pkgs/servers/search/khoj/default.nix
+++ b/pkgs/servers/search/khoj/default.nix
@@ -69,6 +69,7 @@ python3Packages.buildPythonApplication rec {
   meta = with lib; {
     description = "Natural Language Search Assistant for your Org-Mode and Markdown notes, Beancount transactions and Photos";
     homepage = "https://github.com/debanjum/khoj";
+    changelog = "https://github.com/debanjum/khoj/releases/tag/${version}";
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ dit7ya ];
   };
