From: "zanculmarktum" <zanculmarktum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't set console font in 21.05
Date: Thu, 03 Jun 2021 18:44:31 +0000
Message-ID: <125521.c854095341@nixpkgs.nixlore.dev>
In-Reply-To: <125521@nixpkgs.nixlore.dev>
References: <125521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125521#issuecomment-854095341
X-GitHub-Login: zanculmarktum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask why `./search-paths.patch` was being dropped in `21.05`?

```patch
--- a/pkgs/os-specific/linux/kbd/default.nix
+++ b/pkgs/os-specific/linux/kbd/default.nix
@@ -18,13 +25,8 @@ stdenv.mkDerivation rec {
     "--disable-nls"
   ];
 
-  patches = [ ./search-paths.patch ];
-
   postPatch =
     ''
```
