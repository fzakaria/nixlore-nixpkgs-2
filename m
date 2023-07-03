From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rars: 1.5 -> 1.6
Date: Mon, 03 Jul 2023 21:31:40 +0000
Message-ID: <241306.rc1251292502@nixpkgs.nixlore.dev>
In-Reply-To: <241306.patch.d66b90ae592a@nixpkgs.nixlore.dev>
References: <241306@nixpkgs.nixlore.dev> <241306.patch.d66b90ae592a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241306#discussion_r1251292502
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rars/default.nix b/pkgs/development/tools/rars/default.nix
> @@ -2,11 +2,11 @@
> [...]
> -  version = "1.5";
> +  version = "1.6";
>  
>    src = fetchurl {
> -    url = "https://github.com/TheThirdOne/rars/releases/download/v${version}/rars1_5.jar";
> -    sha256 = "sha256-w75gfARfR46Up6qng1GYL0u8ENfpD3xHhl/yp9lEcUE=";
> +    url = "https://github.com/TheThirdOne/rars/releases/download/v${version}/rars1_6.jar";
> +    sha256 = "sha256-eA9zDrRXsbpgnpaKzMLIt32PksPZ2/MMx/2zz7FOjCQ=";

```suggestion
    hash = "sha256-eA9zDrRXsbpgnpaKzMLIt32PksPZ2/MMx/2zz7FOjCQ=";
```
