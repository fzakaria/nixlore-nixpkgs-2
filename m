From: "junji hashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/tools/audio/kaldi/default.nix
Date: Fri, 24 Sep 2021 09:16:55 +0000
Message-ID: <139299.patch.c1d266076501@nixpkgs.nixlore.dev>
In-Reply-To: <139299@nixpkgs.nixlore.dev>
References: <139299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139299/commits/c1d266076501052f2241c46e8e69d7169a02d888
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jörg Thalheim <Mic92@users.noreply.github.com>
---
 pkgs/tools/audio/kaldi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/audio/kaldi/default.nix b/pkgs/tools/audio/kaldi/default.nix
index fd2c642d0123..ef725408b13e 100644
--- a/pkgs/tools/audio/kaldi/default.nix
+++ b/pkgs/tools/audio/kaldi/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
       # https://github.com/kaldi-asr/kaldi/blob/c9d8b9ad3fef89237ba5517617d977b7d70a7ed5/cmake/VersionHelper.cmake#L8
       echo 0
     elif [[ "$1" == "rev-parse" ]]; then
-      echo 0bca6e76d24647427356dc242b0adbf3b5f1a8d9
+      echo ${openfst.rev}
       echo 0
     fi
     true
