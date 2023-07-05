From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Wed, 05 Jul 2023 12:38:52 +0000
Message-ID: <186462.rc1253047333@nixpkgs.nixlore.dev>
In-Reply-To: <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev> <186462.patch.2b2c6f4c287c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#discussion_r1253047333
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/kent/default.nix b/pkgs/applications/science/biology/kent/default.nix
> @@ -24,9 +25,7 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libpng libuuid zlib bzip2 xz openssl curl libmysqlclient ];
>  
> -  patchPhase = ''
> -    runHook prePatch
> -
> +  prePatch = ''

```suggestion
  postPatch = ''
```
