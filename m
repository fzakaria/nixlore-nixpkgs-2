From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scala-cli: 0.0.9 -> 0.1.0
Date: Sun, 30 Jan 2022 04:43:51 +0000
Message-ID: <157217.rc795125151@nixpkgs.nixlore.dev>
In-Reply-To: <157217.patch.e023c8d6d9b8@nixpkgs.nixlore.dev>
References: <157217@nixpkgs.nixlore.dev> <157217.patch.e023c8d6d9b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157217#discussion_r795125151
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/scala-cli/default.nix b/pkgs/development/tools/build-managers/scala-cli/default.nix
> @@ -1,15 +1,15 @@
> [...]
>  let
> -  version = "0.0.9";
> +  version = "0.1.0";
>    assets = {
>      x86_64-darwin = {
>        asset = "scala-cli-x86_64-apple-darwin.gz";
> -      sha256 = "sha256-1KwJuapqGhMEIMwrJp2LKlpYFtl+OP9DyaMtge9ZedI=";
> +      sha256 = "sha256-YoMwtaif7q7Ht8fWRQRGeP0.3Pl5KTIUk8fGGKhelc68";

```suggestion
      sha256 = "sha256-YoMwtaif7q7Ht8fWRQRGeP03Pl5KTIUk8fGGKhelc68=";
```
