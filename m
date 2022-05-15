From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: warn about use of stdenv.glibc
Date: Sun, 15 May 2022 18:09:09 +0000
Message-ID: <172391.rc873204591@nixpkgs.nixlore.dev>
In-Reply-To: <172391.patch.c1fffdfffb43@nixpkgs.nixlore.dev>
References: <172391@nixpkgs.nixlore.dev> <172391.patch.c1fffdfffb43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172391#discussion_r873204591
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/baudline/default.nix b/pkgs/applications/audio/baudline/default.nix
> @@ -1,5 +1,5 @@
>  { lib, stdenv, fetchurl, libXmu, libXt, libX11, libXext, libXxf86vm, libjack2
> -, makeWrapper
> +, makeWrapper, glibc

```suggestion
, makeWrapper
```
