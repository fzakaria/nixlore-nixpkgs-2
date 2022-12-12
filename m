From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: add package tests
Date: Mon, 12 Dec 2022 23:54:05 +0000
Message-ID: <205770.rc1046529572@nixpkgs.nixlore.dev>
In-Reply-To: <205770.patch.44daadff5052@nixpkgs.nixlore.dev>
References: <205770@nixpkgs.nixlore.dev> <205770.patch.44daadff5052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205770#discussion_r1046529572
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/proj/default.nix b/pkgs/development/libraries/proj/default.nix
> @@ -13,14 +14,14 @@
>  , python3
>  }:
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {

```suggestion
stdenv.mkDerivation (finalAttrs: rec {
```
