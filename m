From: "Cody Hiar" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update doc/builders/fetchers.chapter.md
Date: Tue, 28 Jun 2022 21:18:14 +0000
Message-ID: <179489.patch.6d0bf6ae0549@nixpkgs.nixlore.dev>
In-Reply-To: <179489@nixpkgs.nixlore.dev>
References: <179489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179489/commits/6d0bf6ae0549c37caae3f337219e622701b30402
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Valentin Gagarin <valentin.gagarin@tweag.io>
---
 doc/builders/fetchers.chapter.md | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index e52d01cbb8eb..ce6c214259a3 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -32,7 +32,9 @@ fetchurl {
 };
 ```
 
-Hash mismatches generate an error message containing the correct sha256.
+Use the resulting error message to determine the correct hash.
+
+<error message here>
 
 A similar problem arises while testing changes to a fetcher's implementation. If the output of the derivation already exists in the Nix store, test failures can go undetected. The [`invalidateFetcherByDrvHash`](#tester-invalidateFetcherByDrvHash) function helps prevent reusing cached derivations.
 
