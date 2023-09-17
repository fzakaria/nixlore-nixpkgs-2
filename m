From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vencord: 1.4.6 -> 1.4.7
Date: Sun, 17 Sep 2023 23:52:25 +0000
Message-ID: <255744.rc1328167531@nixpkgs.nixlore.dev>
In-Reply-To: <255744.patch.b6ae95f74b9e@nixpkgs.nixlore.dev>
References: <255744@nixpkgs.nixlore.dev> <255744.patch.b6ae95f74b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255744#discussion_r1328167531
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vencord/default.nix b/pkgs/misc/vencord/default.nix
> @@ -17,7 +17,7 @@ buildNpmPackage rec {
>      owner = "Vendicated";
>      repo = "Vencord";
>      rev = "v${version}";
> -    sha256 = "sha256-LVFCf2BdTdl4t+Fp2oM7jAskzGx/fhSr6tNcaZ1X8xA=";
> +    sha256 = "sha256-bSLPZJyBKws+6IE4YTgQTMau5yKpHJdq5tw6Jg1Uc/s=";

```suggestion
    hash = "sha256-bSLPZJyBKws+6IE4YTgQTMau5yKpHJdq5tw6Jg1Uc/s=";
```
