From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Doc tweak: "Build" -> "Substitute"
Date: Tue, 04 Oct 2022 04:17:18 +0000
Message-ID: <194345.patch.700e6e588e94@nixpkgs.nixlore.dev>
In-Reply-To: <194345@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345/commits/700e6e588e942fb395d938068bbb8e9338a413ed
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/builders/images/binarycache.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/binarycache.section.md b/doc/builders/images/binarycache.section.md
index 71dc26311cf0..fe2772f33b4b 100644
--- a/doc/builders/images/binarycache.section.md
+++ b/doc/builders/images/binarycache.section.md
@@ -36,7 +36,7 @@ Copy the resulting directory to the other machine, `host2`:
 scp result host2:/tmp/hello-cache
 ```
 
-Build the derivation using the flat-file binary cache on the other machine, `host2`:
+Substitute the derivation using the flat-file binary cache on the other machine, `host2`:
 ```shellSession
 nix-build -A hello '<nixpkgs>' \
   --option require-sigs false \
