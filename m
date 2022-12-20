From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib/strings: replace poop emoji
Date: Tue, 20 Dec 2022 12:46:35 +0000
Message-ID: <206999.patch.a22c5bb8ac82@nixpkgs.nixlore.dev>
In-Reply-To: <206999@nixpkgs.nixlore.dev>
References: <206999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206999/commits/a22c5bb8ac8219f59f9e1cd310b35eeb165d6726
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Come on now.
---
 lib/strings.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/strings.nix b/lib/strings.nix
index 8a19bc56ed5c..20f6db08cebc 100644
--- a/lib/strings.nix
+++ b/lib/strings.nix
@@ -281,7 +281,7 @@ rec {
        => [ ]
        stringToCharacters "abc"
        => [ "a" "b" "c" ]
-       stringToCharacters "💩"
+       stringToCharacters "🦄"
        => [ "�" "�" "�" "�" ]
   */
   stringToCharacters = s:
