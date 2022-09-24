From: "Joel" <joel@joel.tokyo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove my gpg key
Date: Sat, 24 Sep 2022 07:02:15 +0000
Message-ID: <192715.patch.77f115c44b6c@nixpkgs.nixlore.dev>
In-Reply-To: <192715@nixpkgs.nixlore.dev>
References: <192715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192715/commits/77f115c44b6c58735478a747187c916b333abb5a
X-GitHub-Login: jyooru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now use my SSH key to sign my commits.
---
 maintainers/maintainer-list.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 272d236578cd..93f7bc7244aa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6825,9 +6825,6 @@
     github = "jyooru";
     githubId = 63786778;
     name = "Joel";
-    keys = [{
-      fingerprint = "9148 DC9E F4D5 3EB6 A30E  8EF0 1855 0BD2 05E9 EF64";
-    }];
   };
   jyp = {
     email = "jeanphilippe.bernardy@gmail.com";
