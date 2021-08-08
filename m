From: "Daniil Iaitskov" <daniil.iaitskov@soostone.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs-21.05-darwin upgrade python 3.9.4 -> 3.9.6
Date: Sun, 08 Aug 2021 23:24:12 +0000
Message-ID: <133199.patch.4b9fe33225b3@nixpkgs.nixlore.dev>
In-Reply-To: <133199@nixpkgs.nixlore.dev>
References: <133199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133199/commits/4b9fe33225b3e9229b4fe52b479dd0768597546d
X-GitHub-Login: yaitskov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/python/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 328ed715baee..a9c767e6c744 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -179,10 +179,11 @@ in {
     sourceVersion = {
       major = "3";
       minor = "9";
-      patch = "4";
+      patch = "6";
       suffix = "";
     };
-    sha256 = "Sw5mRKdvjfhkriSsUApRu/aL0Jj2oXPifTthzcqaoTQ=";
+    # sha256 = "Sw5mRKdvjfhkriSsUApRu/aL0Jj2oXPifTthzcqaoTQ=";
+    sha256 = "12hhw2685i68pwfx5hdkqngzhbji4ccyjmqb5rzvkigg6fpj0y9r" ;
     inherit (darwin) configd;
     inherit passthruFun;
   };
