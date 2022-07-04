From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] topgrade: fix build on darwin
Date: Mon, 04 Jul 2022 11:26:39 +0000
Message-ID: <179880.rc912907976@nixpkgs.nixlore.dev>
In-Reply-To: <179880.patch.01660583c015@nixpkgs.nixlore.dev>
References: <179880@nixpkgs.nixlore.dev> <179880.patch.01660583c015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179880#discussion_r912907976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/topgrade/default.nix b/pkgs/tools/misc/topgrade/default.nix
> @@ -32,7 +35,6 @@ rustPlatform.buildRustPackage rec {
>      description = "Upgrade all the things";
>      homepage = "https://github.com/r-darwish/topgrade";
>      license = licenses.gpl3Only;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> -    broken = stdenv.isDarwin;
> +    maintainers = with maintainers; [ xyenon SuperSandro2000 ];

```suggestion
    maintainers = with maintainers; [ SuperSandro2000 xyenon ];
```
