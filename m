From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] less: 600 -> 608
Date: Tue, 06 Sep 2022 10:14:15 +0000
Message-ID: <189974.rc963526581@nixpkgs.nixlore.dev>
In-Reply-To: <189974.patch.b61fb50ddee8@nixpkgs.nixlore.dev>
References: <189974@nixpkgs.nixlore.dev> <189974.patch.b61fb50ddee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189974#discussion_r963526581
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/less/default.nix b/pkgs/tools/misc/less/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "less";
> -  version = "600";
> +  version = "608";
>  
>    src = fetchurl {
>      url = "https://www.greenwoodsoftware.com/less/less-${version}.tar.gz";
> -    sha256 = "sha256-ZjPWqis8xxevssIFd4x8QsRiD2Ox1oLz0SyYrwvnTSA=";
> +    sha256 = "1i75fgbmjl0i1q67f4322xmn1ablim4j15xv95cq27bcvs7fni4n";

Hash is wrong.

https://logs.nix.ci/?key=nixos/nixpkgs.189974&attempt_id=bad859ad-ef80-4749-babe-a54ad0ae0a90

```suggestion
    sha256 = "02f2d9d6hyf03va28ip620gjc6rf4aikmdyk47h7frqj18pbx6m6";
```
