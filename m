From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] firefox/update.nix: Use fingerprint instead of keyid
Date: Sat, 19 Jun 2021 05:12:56 +0000
Message-ID: <127439.patch.0530cbdf2cf2@nixpkgs.nixlore.dev>
In-Reply-To: <127439@nixpkgs.nixlore.dev>
References: <127439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127439/commits/0530cbdf2cf21933d37c4af1a21bef50bc5fbcfc
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eaef28d6c42f01f459ef16c52d017ca8665fe70b)
---
 pkgs/applications/networking/browsers/firefox/update.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/update.nix b/pkgs/applications/networking/browsers/firefox/update.nix
index 5bcfe3c84770..bbfd17d1fea8 100644
--- a/pkgs/applications/networking/browsers/firefox/update.nix
+++ b/pkgs/applications/networking/browsers/firefox/update.nix
@@ -21,7 +21,7 @@ writeScript "update-${attrPath}" ''
   set -eux
   HOME=`mktemp -d`
   export GNUPGHOME=`mktemp -d`
-  gpg --receive-keys 61B7B526D98F0353
+  gpg --receive-keys 14F26682D0916CDD81E37B6D61B7B526D98F0353
 
   url=${baseUrl}
 
