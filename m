From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Mon, 07 Feb 2022 10:43:11 +0000
Message-ID: <140777.rc800526173@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r800526173
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ssl/default.nix b/pkgs/development/ocaml-modules/ssl/default.nix
> @@ -24,6 +24,7 @@ buildDunePackage rec {
>      maintainers = [
>        lib.maintainers.maggesi
>        lib.maintainers.anmonteiro
> +      lib.maintainers.dandellion
>      ];

```suggestion
    maintainers = with lib.maintainers; [ maggesi anmonteiro dandellion ];
```
