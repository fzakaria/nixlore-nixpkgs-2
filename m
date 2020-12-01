From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 0.9.5-2 -> 0.9.6
Date: Tue, 01 Dec 2020 15:41:27 +0000
Message-ID: <105589.c736634215@nixpkgs.nixlore.dev>
In-Reply-To: <105589@nixpkgs.nixlore.dev>
References: <105589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105589#issuecomment-736634215
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derp.  Pardon the noise, did not realize 11 is in tree, as my system hasn't been updated in a bit, and I was checking the version with `nix edit`, etc. 🤪 
```diff
diff --git a/pkgs/tools/security/1password-gui/default.nix b/pkgs/tools/security/1password-gui/default.nix
index 620e71f23a0..32963275393 100644
--- a/pkgs/tools/security/1password-gui/default.nix
+++ b/pkgs/tools/security/1password-gui/default.nix
@@ -2,12 +2,12 @@
 , fetchurl
 , appimageTools
 , makeWrapper
-, electron_9
+, electron_11
 , openssl
 }:
 
 let
-  electron = electron_9;
+  electron = electron_11;
 
 in
```
Works fine with `electron_11`
