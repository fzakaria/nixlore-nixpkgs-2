From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] .editorconfig: drop gemset
Date: Thu, 21 Jan 2021 21:28:46 +0000
Message-ID: <110395.patch.91a799fa82ef@nixpkgs.nixlore.dev>
In-Reply-To: <110395@nixpkgs.nixlore.dev>
References: <110395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110395/commits/91a799fa82ef817d88f913084622c3f1235c96ae
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index e21731d10cf7..05f202c118ae 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -63,9 +63,6 @@ insert_final_newline = unset
 [eggs.nix]
 trim_trailing_whitespace = unset
 
-[gemset*.nix]
-insert_final_newline = unset
-
 [nixos/modules/services/networking/ircd-hybrid/*.{conf,in}]
 trim_trailing_whitespace = unset
 
