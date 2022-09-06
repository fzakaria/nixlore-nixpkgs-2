From: "Tor Bjornrud" <tor.bjornrud@nfiindustries.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] doc typo: befor before change and before after
Date: Tue, 06 Sep 2022 21:22:02 +0000
Message-ID: <190062.patch.57fe0ccd65de@nixpkgs.nixlore.dev>
In-Reply-To: <190062@nixpkgs.nixlore.dev>
References: <190062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190062/commits/57fe0ccd65decffbb151c35aac0757376219aebb
X-GitHub-Login: bjornrud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/installation/building-nixos.chapter.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/doc/manual/installation/building-nixos.chapter.md b/nixos/doc/manual/installation/building-nixos.chapter.md
index 17da261fbdaa..5788a45689fd 100644
--- a/nixos/doc/manual/installation/building-nixos.chapter.md
+++ b/nixos/doc/manual/installation/building-nixos.chapter.md
@@ -75,6 +75,6 @@ configuration values upon which the correct functioning of the image depends.
 For example, the iso base image overrides those file systems which it needs at a minimum
 for correct functioning, while the installer base image overrides the entire file system
 layout because there can't be any other guarantees on a live medium than those given
-by the live medium itself. The latter is especially true befor formatting the target
+by the live medium itself. The latter is especially true before formatting the target
 block device(s). On the other hand, the netboot iso only overrides its minimum dependencies
 since netboot images are always made-to-target.
