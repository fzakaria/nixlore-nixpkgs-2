From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openimageio2: 2.2.17.0 -> 2.4.6.1
Date: Tue, 27 Dec 2022 22:10:51 +0000
Message-ID: <208013.rc1057936712@nixpkgs.nixlore.dev>
In-Reply-To: <208013.patch.de947d81f3de@nixpkgs.nixlore.dev>
References: <208013@nixpkgs.nixlore.dev> <208013.patch.de947d81f3de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208013#discussion_r1057936712
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openimageio/2.x.nix b/pkgs/applications/graphics/openimageio/2.x.nix
> @@ -16,13 +16,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "OpenImageIO";
>      repo = "oiio";
> -    rev = "Release-${version}";
> -    sha256 = "0jqpb1zci911wdm928addsljxx8zsh0gzbhv9vbw6man4wi93h6h";
> +    rev = "v${version}";
> +    sha256 = "sha256-KXndraB7uZ0ZMcLLvZObzyNxWcDPfAPtkFVmWTKS+TQ=";

For 2.4.6.1:

```suggestion
    sha256 = "sha256-oBICukkborxXFHXyM2rIn5qSbCWECjwDQI9MUg13IRU=";
```
