From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] nixos/tests/pulseaudio: fix url to mp3 sample file
Date: Fri, 26 Aug 2022 14:03:53 +0000
Message-ID: <188399.patch.757c0ee4c01d@nixpkgs.nixlore.dev>
In-Reply-To: <188399@nixpkgs.nixlore.dev>
References: <188399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188399/commits/757c0ee4c01de5c1c1e0856dc2bbeeb01e517f05
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

old URL returns 404

(cherry picked from commit 7df2bb1902e5bfe7a9891c66e11ac9ce20a6a226)
---
 nixos/tests/pulseaudio.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/pulseaudio.nix b/nixos/tests/pulseaudio.nix
index cfdc61bc6c2b..f23be66fdda8 100644
--- a/nixos/tests/pulseaudio.nix
+++ b/nixos/tests/pulseaudio.nix
@@ -4,7 +4,7 @@ let
       let
         testFile = pkgs.fetchurl {
           url =
-            "https://file-examples-com.github.io/uploads/2017/11/file_example_MP3_700KB.mp3";
+            "https://file-examples.com/storage/fe5947fd2362fc197a3c2df/2017/11/file_example_MP3_700KB.mp3";
           hash = "sha256-+iggJW8s0/LfA/okfXsB550/55Q0Sq3OoIzuBrzOPJQ=";
         };
 
