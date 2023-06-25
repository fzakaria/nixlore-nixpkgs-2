From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.strings.levenshteinAtMost: fix typo in docs
Date: Sun, 25 Jun 2023 13:26:23 +0000
Message-ID: <239738.patch.ffc55bad92a6@nixpkgs.nixlore.dev>
In-Reply-To: <239738@nixpkgs.nixlore.dev>
References: <239738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239738/commits/ffc55bad92a6f717a961b324466541f916acb9b4
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/strings.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index bb07f40d7a55..5e1a6a4487e7 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -1175,9 +1175,9 @@ rec {
        => false
        levenshteinAtMost 2 "foo" "boa"
        => true
-       levenshteinAtMost 2 "This is a sentence" "this is a sentense."
+       levenshteinAtMost 2 "This is a sentence" "this is a sentence."
        => false
-       levenshteinAtMost 3 "This is a sentence" "this is a sentense."
+       levenshteinAtMost 3 "This is a sentence" "this is a sentence."
        => true
 
   */
