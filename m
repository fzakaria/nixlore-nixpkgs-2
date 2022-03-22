From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] katago: 1.10.0 -> 1.11.0
Date: Tue, 22 Mar 2022 17:25:54 +0000
Message-ID: <165090.rc832439771@nixpkgs.nixlore.dev>
In-Reply-To: <165090.patch.8819350d8294@nixpkgs.nixlore.dev>
References: <165090@nixpkgs.nixlore.dev> <165090.patch.8819350d8294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165090#discussion_r832439771
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/katago/default.nix b/pkgs/games/katago/default.nix
> @@ -29,14 +29,14 @@ assert !enableGPU -> (
>  # of gcc.  If you need to use cuda10, please override stdenv with gcc8Stdenv
>  stdenv.mkDerivation rec {
>    pname = "katago";
> -  version = "1.10.0";
> +  version = "1.11.0";
>    githash = "ff49d04ad6bcfa056c63492439a41e2f3bce0847";

```suggestion
  githash = "d8d0cd76cf73df08af3d7061a639488ae9494419";
```

Need to update the git hash for contrib.
