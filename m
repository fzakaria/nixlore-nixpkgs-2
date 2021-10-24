From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] altair-graphql-client: 4.0.2 -> 4.1.0
Date: Sun, 24 Oct 2021 14:57:52 +0000
Message-ID: <142753.rc735130838@nixpkgs.nixlore.dev>
In-Reply-To: <142753.patch.32f40e7c0f92@nixpkgs.nixlore.dev>
References: <142753@nixpkgs.nixlore.dev> <142753.patch.32f40e7c0f92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142753#discussion_r735130838
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/altair-graphql-client/default.nix b/pkgs/development/tools/altair-graphql-client/default.nix
> @@ -2,12 +2,13 @@
> [...]
> +  version = "4.1.0";
>    name = "${pname}-v${version}";
>  
>    src = fetchurl {
> -    url = "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
> -    sha256 = "sha256-HCoK+ljcTmyBZSCDe6u2x2urqrQfi3DIlXfCqGWvl3E=";
> +    url =
> +      "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";

```suggestion
    url = "https://github.com/imolorhe/altair/releases/download/v${version}/altair_${version}_x86_64_linux.AppImage";
```
