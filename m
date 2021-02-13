From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_14: set knownVulnerabilities
Date: Sat, 13 Feb 2021 22:28:23 +0000
Message-ID: <113054.patch.57e004b622ad@nixpkgs.nixlore.dev>
In-Reply-To: <113054@nixpkgs.nixlore.dev>
References: <113054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113054/commits/57e004b622adf2334ae83beea7dcf055f9072876
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for Go 1.14 ended with the release of Go 1.16: https://golang.org/doc/devel/release.html#policy
---
 pkgs/development/compilers/go/1.14.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
index 43ae68ebc15f..b425f184badd 100644
--- a/pkgs/development/compilers/go/1.14.nix
+++ b/pkgs/development/compilers/go/1.14.nix
@@ -253,5 +253,8 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = teams.golang.members;
     platforms = platforms.linux ++ platforms.darwin;
+    knownVulnerabilities = [
+      "Support for Go 1.14 ended with the release of Go 1.16: https://golang.org/doc/devel/release.html#policy"
+    ];
   };
 }
