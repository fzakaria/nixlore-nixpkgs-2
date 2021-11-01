From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] edk2: pull upstream brotli fix for gcc-11
Date: Mon, 01 Nov 2021 20:08:28 +0000
Message-ID: <144137.rc740496468@nixpkgs.nixlore.dev>
In-Reply-To: <144137.patch.2e131af5fae3@nixpkgs.nixlore.dev>
References: <144137@nixpkgs.nixlore.dev> <144137.patch.2e131af5fae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144137#discussion_r740496468
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/edk2/default.nix b/pkgs/development/compilers/edk2/default.nix
> @@ -1,7 +1,7 @@
>  {
>    stdenv,
>    clangStdenv,
> -  fetchgit,
> +  fetchFromGitHub,
>    fetchpatch,
>    libuuid,
>    python3,

```suggestion
, fetchFromGitHub
, fetchpatch
, libuuid
, python3
```

nit
