From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .editorconfig: fix for node-packages
Date: Sun, 31 May 2020 04:18:41 +0000
Message-ID: <89236.patch.40eaca1c9649@nixpkgs.nixlore.dev>
In-Reply-To: <89236@nixpkgs.nixlore.dev>
References: <89236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89236/commits/40eaca1c9649fb72727a36d806c2f32602c40b68
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.editorconfig b/.editorconfig
index 6ddf627f67e1..a4a872ed5c85 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -63,7 +63,7 @@ trim_trailing_whitespace = unset
 [pkgs/development/mobile/androidenv/generated/{addons,packages}.nix]
 trim_trailing_whitespace = unset
 
-[pkgs/development/node-packages/*-v*.nix]
+[pkgs/development/node-packages/node-packages.nix]
 insert_final_newline = unset
 
 [pkgs/servers/dict/wordnet_structures.py]
