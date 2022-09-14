From: "Et7f3" <cadeaudeelie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: remove duplicate C{C,XX}${role_post}
Date: Wed, 14 Sep 2022 00:43:38 +0000
Message-ID: <191134.patch.d937f6fc2fa3@nixpkgs.nixlore.dev>
In-Reply-To: <191134@nixpkgs.nixlore.dev>
References: <191134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191134/commits/d937f6fc2fa35c40b846ad7cae2c41250cc9dc0c
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be typo but I don't know which other variable was intended to be named. This can also come from a merge conflict.
---
 pkgs/build-support/cc-wrapper/setup-hook.sh | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/setup-hook.sh b/pkgs/build-support/cc-wrapper/setup-hook.sh
index 6a913cc4eac7..be01c51a71ff 100644
--- a/pkgs/build-support/cc-wrapper/setup-hook.sh
+++ b/pkgs/build-support/cc-wrapper/setup-hook.sh
@@ -107,8 +107,6 @@ fi
 
 export NIX_CC${role_post}=@out@
 
-export CC${role_post}=@named_cc@
-export CXX${role_post}=@named_cxx@
 export CC${role_post}=@named_cc@
 export CXX${role_post}=@named_cxx@
 
