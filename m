From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: 15.2.2 -> 15.2.3
Date: Sat, 06 May 2023 10:06:42 +0000
Message-ID: <230233.rc1186674628@nixpkgs.nixlore.dev>
In-Reply-To: <230233.patch.e98366c1555a@nixpkgs.nixlore.dev>
References: <230233@nixpkgs.nixlore.dev> <230233.patch.e98366c1555a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230233#discussion_r1186674628
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -15,15 +15,16 @@ let
> [...]
>  
> -  version = "15.2.2";
> +  version = "15.2.3";
>    src = fetchzip {
>      url = "https://github.com/balena-io/balena-cli/releases/download/v${version}/balena-cli-v${version}-${plat}-standalone.zip";
> -    inherit sha256;
> +    # inherit sha256;
> +    sha256 = "";

```suggestion
    inherit sha256;
```
