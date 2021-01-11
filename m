From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils: 2019-05-03 -> 0.0.2
Date: Mon, 11 Jan 2021 15:13:07 +0000
Message-ID: <109025.rc555115743@nixpkgs.nixlore.dev>
In-Reply-To: <109025.patch.5d1545843970@nixpkgs.nixlore.dev>
References: <109025@nixpkgs.nixlore.dev> <109025.patch.5d1545843970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109025#discussion_r555115743
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -2,19 +2,25 @@
> [...]
>  }:
>  
> -rustPlatform.buildRustPackage {
> -  name = "uutils-coreutils-2019-05-03";
> +let
> +  pname = "uutils-coreutils";
> +
> +  version = "0.0.2";

```suggestion
  pname = "uutils-coreutils";
  version = "0.0.2";
```
