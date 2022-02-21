From: "Adam Joseph" <54836058+a-m-joseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] Update pkgs/top-level/stage.nix
Date: Mon, 21 Feb 2022 04:44:25 +0000
Message-ID: <161158.patch.3cf831874e1d@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158/commits/3cf831874e1dd5a804f4c86910c5129096e8a708
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: John Ericson <git@JohnEricson.me>
---
 pkgs/top-level/stage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 8ca69315b542..3945df7534b3 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -66,7 +66,7 @@
 let
   # This is a function from parsed platforms (like
   # stdenv.hostPlatform.parsed) to parsed platforms.
-  makeStaticParsedPlatform = parsed:
+  makeMuslParsedPlatform = parsed:
     # The following line guarantees that the output of this function
     # is a well-formed platform with no missing fields.  It will be
     # uncommented in a separate PR, in case it breaks the build.
