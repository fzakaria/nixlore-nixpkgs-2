From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pngquant: 2.12.5 -> 2.14.1
Date: Sun, 02 May 2021 11:27:50 +0000
Message-ID: <121470.rc624678749@nixpkgs.nixlore.dev>
In-Reply-To: <121470.patch.32ea92d807f5@nixpkgs.nixlore.dev>
References: <121470@nixpkgs.nixlore.dev> <121470.patch.32ea92d807f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121470#discussion_r624678749
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngquant/default.nix b/pkgs/tools/graphics/pngquant/default.nix
> @@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {

```suggestion
  doCheck = true;

  meta = with lib; {
```
