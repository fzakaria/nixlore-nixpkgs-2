From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty: 0.7.2 -> 0.8.0
Date: Wed, 19 May 2021 22:13:12 +0000
Message-ID: <123714.r663703593@nixpkgs.nixlore.dev>
In-Reply-To: <123714@nixpkgs.nixlore.dev>
References: <123714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123714#pullrequestreview-663703593
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```diff
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage rec {
   outputs = [ "out" "terminfo" ];
 
   postPatch = ''
-    substituteInPlace alacritty/src/config/mouse.rs \
+    substituteInPlace alacritty/src/config/ui_config.rs \
       --replace xdg-open ${xdg-utils}/bin/xdg-open
   '';
```
