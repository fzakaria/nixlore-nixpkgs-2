From: "Bheesham Persaud" <me@bheesham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] publicsuffix-list: unstable-2021-09-03 -> unstable-2023-02-16
Date: Fri, 17 Feb 2023 00:08:41 +0000
Message-ID: <216725.patch.c41884241c0a@nixpkgs.nixlore.dev>
In-Reply-To: <216725@nixpkgs.nixlore.dev>
References: <216725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216725/commits/c41884241c0ac8973a4be5b54925c7f7b21e46dd
X-GitHub-Login: bheesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/publicsuffix-list/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/misc/publicsuffix-list/default.nix b/pkgs/data/misc/publicsuffix-list/default.nix
index 063e120d3c4b..9c6a5029d0c4 100644
--- a/pkgs/data/misc/publicsuffix-list/default.nix
+++ b/pkgs/data/misc/publicsuffix-list/default.nix
@@ -2,13 +2,13 @@
 
 let
   pname = "publicsuffix-list";
-  version = "2021-09-03";
+  version = "2023-02-16";
 in fetchFromGitHub {
   name = "${pname}-${version}";
   owner = "publicsuffix";
   repo = "list";
-  rev = "2533d032871e1ef1f410fc0754b848d4587c8021";
-  sha256 = "sha256-Q8uIXM1CMu8dlWcVoL17M1XRGu3kG7Y7jpx0oHQh+2I=";
+  rev = "8ec4d3049fe139f92937b6137155c33b81dcaf18";
+  sha256 = "sha256-wA8zk0iADFNP33veIf+Mfx22zdMzHsMNWEizMp1SnuA=";
 
   postFetch = ''
     install -Dm0444 $out/public_suffix_list.dat $out/tests/test_psl.txt -t $out/share/publicsuffix
