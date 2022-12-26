From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bash: 5.1 -> 5.2, readline: 8.1 -> 8.2
Date: Mon, 26 Dec 2022 02:16:55 +0000
Message-ID: <207083.rc1057030571@nixpkgs.nixlore.dev>
In-Reply-To: <207083.patch.aae36e686916@nixpkgs.nixlore.dev>
References: <207083@nixpkgs.nixlore.dev> <207083.patch.aae36e686916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207083#discussion_r1057030571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13514,16 +13512,16 @@ with pkgs;
>  
>    any-nix-shell = callPackage ../shells/any-nix-shell { };
>  
> -  bash = lowPrio (callPackage ../shells/bash/5.1.nix {
> +  bash = lowPrio (callPackage ../shells/bash/5.2.nix {

```suggestion
  bash = lowPrio (callPackage ../shells/bash/5.nix {
```
We might as well remove it to make updates easier
