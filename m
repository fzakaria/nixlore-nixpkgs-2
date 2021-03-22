From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk/darwin: move version out of name
Date: Mon, 22 Mar 2021 12:00:24 +0000
Message-ID: <117214.rc598653096@nixpkgs.nixlore.dev>
In-Reply-To: <117214.patch.5b8a0c92fed8@nixpkgs.nixlore.dev>
References: <117214@nixpkgs.nixlore.dev> <117214.patch.5b8a0c92fed8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117214#discussion_r598653096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/default.nix b/pkgs/development/compilers/openjdk/darwin/default.nix
> @@ -7,10 +7,11 @@ let
>    };
>  
>    jdk = stdenv.mkDerivation rec {
> -    name = "zulu15.28.51-ca-jdk15.0.1";
> +    pname = "zulu15.28.51-ca-jdk";
> +    version = "15.0.1";

```suggestion
    pname = "zulu";
    version = "15.28.51-ca-jdk15.0.1";
```

maybe? but I am not sure.

Also just found the same bug.
