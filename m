From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superTuxKart: 1.1 -> 1.2
Date: Wed, 25 Nov 2020 02:14:48 +0000
Message-ID: <102407.rc530063349@nixpkgs.nixlore.dev>
In-Reply-To: <102407.patch.df4de2fcc469@nixpkgs.nixlore.dev>
References: <102407@nixpkgs.nixlore.dev> <102407.patch.df4de2fcc469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102407#discussion_r530063349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -1,44 +1,41 @@
>  { stdenv, fetchFromGitHub, fetchsvn, cmake, pkgconfig, makeWrapper

```suggestion
{ stdenv, fetchFromGitHub, fetchsvn, cmake, pkg-config, makeWrapper
```
