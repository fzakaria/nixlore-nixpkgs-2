From: "midchildan" <git@midchildan.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] .editorconfig: disable for Apple nib files
Date: Sat, 04 Jun 2022 07:16:25 +0000
Message-ID: <176203.patch.72152f2bcf9b@nixpkgs.nixlore.dev>
In-Reply-To: <176203@nixpkgs.nixlore.dev>
References: <176203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176203/commits/72152f2bcf9ba93a7889a13485a356ad1b267b7f
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/.editorconfig b/.editorconfig
index 3c7962ab4d8b..a4f216d71a22 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -60,6 +60,13 @@ indent_size = unset
 [*.md]
 trim_trailing_whitespace = unset
 
+# binaries
+[*.nib]
+end_of_line = unset
+insert_final_newline = unset
+trim_trailing_whitespace = unset
+charset = unset
+
 [eggs.nix]
 trim_trailing_whitespace = unset
 
