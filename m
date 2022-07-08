From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terra: 1.0.0-beta5 -> 1.0.4
Date: Fri, 08 Jul 2022 23:20:40 +0000
Message-ID: <180777.rc917183829@nixpkgs.nixlore.dev>
In-Reply-To: <180777.patch.3593e17c89e7@nixpkgs.nixlore.dev>
References: <180777@nixpkgs.nixlore.dev> <180777.patch.3593e17c89e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180777#discussion_r917183829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/terra/default.nix b/pkgs/development/compilers/terra/default.nix
> @@ -30,13 +30,13 @@ let
> [...]
> +  version = "1.0.4";
>  
>    src = fetchFromGitHub {
>      owner = "terralang";
>      repo = "terra";
> -    rev = "bcc5a81649cb91aaaff33790b39c87feb5f7a4c2";
> -    sha256 = "0jb147vbvix3zvrq6ln321jdxjgr6z68pdrirjp4zqmx78yqlcx3";
> +    rev = "ab21125914b0a02b27ad5e6197a817638079f235";

```suggestion
    rev = "release-${version}";
```
