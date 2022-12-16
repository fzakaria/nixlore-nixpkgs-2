From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sioyek: unstable-2022-08-30 -> 2.0.0
Date: Fri, 16 Dec 2022 19:03:07 +0000
Message-ID: <206432.rc1051069080@nixpkgs.nixlore.dev>
In-Reply-To: <206432.patch.8e94a4368799@nixpkgs.nixlore.dev>
References: <206432@nixpkgs.nixlore.dev> <206432.patch.8e94a4368799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206432#discussion_r1051069080
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -15,15 +15,15 @@
>  , wrapQtAppsHook
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
