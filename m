From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ventoy: remove dead code
Date: Tue, 25 Jul 2023 14:01:08 +0000
Message-ID: <245387.patch.d80e7644338d@nixpkgs.nixlore.dev>
In-Reply-To: <245387@nixpkgs.nixlore.dev>
References: <245387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245387/commits/d80e7644338d1002d7a3787d18046a903c530c19
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/ventoy/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/cd-dvd/ventoy/default.nix b/pkgs/tools/cd-dvd/ventoy/default.nix
index bc29040d89d4..1983018788ea 100644
--- a/pkgs/tools/cd-dvd/ventoy/default.nix
+++ b/pkgs/tools/cd-dvd/ventoy/default.nix
@@ -1,7 +1,6 @@
 { lib
 , stdenv
 , fetchurl
-, fetchpatch
 , autoPatchelfHook
 , bash
 , copyDesktopItems
