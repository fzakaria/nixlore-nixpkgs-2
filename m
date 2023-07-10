From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elf2uf2-rs: support darwin
Date: Mon, 10 Jul 2023 08:50:32 +0000
Message-ID: <242570.rc1257930638@nixpkgs.nixlore.dev>
In-Reply-To: <242570.patch.62b322de1ccc@nixpkgs.nixlore.dev>
References: <242570@nixpkgs.nixlore.dev> <242570.patch.62b322de1ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242570#discussion_r1257930638
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18747,7 +18747,9 @@ with pkgs;
>  
>    electron-fiddle = callPackage ../development/tools/electron-fiddle { };
>  
> -  elf2uf2-rs = callPackage ../development/embedded/elf2uf2-rs { };
> +  elf2uf2-rs = callPackage ../development/embedded/elf2uf2-rs {

```suggestion
  elf2uf2-rs = darwin.apple_sdk_11_0.callPackage ../development/embedded/elf2uf2-rs {
```
