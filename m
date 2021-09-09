From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_15: set knownVulnerabilities
Date: Thu, 09 Sep 2021 23:38:52 +0000
Message-ID: <137237.patch.f28784ea3475@nixpkgs.nixlore.dev>
In-Reply-To: <137237@nixpkgs.nixlore.dev>
References: <137237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137237/commits/f28784ea34755d1fd54b00ec2ef9d2d5162c6772
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support for Go 1.15 ended with the release of Go 1.17: https://golang.org/doc/devel/release.html#policy
---
 pkgs/development/compilers/go/1.15.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/go/1.15.nix b/pkgs/development/compilers/go/1.15.nix
index f9bba06d6336..5ec8a36e795c 100644
--- a/pkgs/development/compilers/go/1.15.nix
+++ b/pkgs/development/compilers/go/1.15.nix
@@ -281,5 +281,8 @@ stdenv.mkDerivation rec {
     maintainers = teams.golang.members;
     platforms = platforms.linux ++ platforms.darwin;
     badPlatforms = [ "aarch64-darwin" ];
+    knownVulnerabilities = [
+      "Support for Go 1.15 ended with the release of Go 1.17: https://golang.org/doc/devel/release.html#policy"
+    ];
   };
 }
