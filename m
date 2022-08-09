From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlc: 1.14.0 -> 1.15.0
Date: Tue, 09 Aug 2022 21:17:58 +0000
Message-ID: <185753.rc941812025@nixpkgs.nixlore.dev>
In-Reply-To: <185753.patch.5e3486c15c26@nixpkgs.nixlore.dev>
References: <185753@nixpkgs.nixlore.dev> <185753.patch.5e3486c15c26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185753#discussion_r941812025
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/sqlc/default.nix b/pkgs/development/tools/database/sqlc/default.nix
> @@ -11,18 +11,18 @@ buildGoModule {
> [...]
>      rev    = "v${version}";
> -    sha256 = "sha256-+JkNuN5Hv1g1+UpJEBZpf7QV/3A85IVzMa5cfeRSQRo=";
> +    sha256 = "sha256-Ufa5A+lsFSyxe7s0DbLhWW298Y1yaSCazMjGBryyMYY=";
>    };
>  
>    proxyVendor = true;
> -  vendorSha256 = "sha256-QG/pIsK8krBaO5IDgln10jpCnlw3XC8sIYyzuwYjTs0=";
> +  vendorSha256 = "sha256-KatF4epCzyQCoAGk1verjAYNrFcmcLiVyDI2542Vm3k=";

```suggestion
  vendorHash = "sha256-KatF4epCzyQCoAGk1verjAYNrFcmcLiVyDI2542Vm3k=";
```
