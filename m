From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Move psutil to propagatedBuildInputs
Date: Sat, 22 May 2021 06:01:13 +0000
Message-ID: <123978.patch.c9c5b347dd29@nixpkgs.nixlore.dev>
In-Reply-To: <123978@nixpkgs.nixlore.dev>
References: <123978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123978/commits/c9c5b347dd29ef50b623ce80a3dca034ff2f5b8d
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/powerline-mem-segment/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/powerline-mem-segment/default.nix b/pkgs/development/python-modules/powerline-mem-segment/default.nix
index 5ce84236b040..411d13f22533 100644
--- a/pkgs/development/python-modules/powerline-mem-segment/default.nix
+++ b/pkgs/development/python-modules/powerline-mem-segment/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
     sha256 = "0507zw7g449zk7dcq56adcdp71inbqfdmp6y5yk4x4j7kkp6pii9";
   };
 
-  buildInputs = [ psutil ];
+  propagatedBuildInputs = [ psutil ];
 
   meta = with lib; {
     description = "Segment for Powerline showing the current memory usage in percent or absolute values.";
