From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenvAdapters: add useMoldLinker
Date: Tue, 14 Feb 2023 23:14:59 +0000
Message-ID: <216383.rc1106475031@nixpkgs.nixlore.dev>
In-Reply-To: <216383.patch.b5abc3d0907c@nixpkgs.nixlore.dev>
References: <216383@nixpkgs.nixlore.dev> <216383.patch.b5abc3d0907c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216383#discussion_r1106475031
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
> @@ -192,7 +192,7 @@ stdenv.mkDerivation {
>        unset ldInner
>      '') + ''
>  
> -      for variant in ld.gold ld.bfd ld.lld; do
> +      for variant in ld.gold ld.bfd ld.lld ld.mold; do

```suggestion
      for variant in ld.*; do
```
Is it time to do this instead?
