From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.8.3 -> 1.9.0
Date: Wed, 07 Jun 2023 18:18:26 +0000
Message-ID: <235691.rc1221996463@nixpkgs.nixlore.dev>
In-Reply-To: <235691.patch.e247f87a6b74@nixpkgs.nixlore.dev>
References: <235691@nixpkgs.nixlore.dev> <235691.patch.e247f87a6b74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235691#discussion_r1221996463
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/sbt/default.nix b/pkgs/development/tools/build-managers/sbt/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "sbt";
> -  version = "1.8.3";
> +  version = "1.9.0";
>  
>    src = fetchurl {
>      url = "https://github.com/sbt/sbt/releases/download/v${version}/sbt-${version}.tgz";
> -    sha256 = "sha256-IfQhB4b9aP0V3KP0yO6crg2yScVOGw726Cnp+kk2Qjo=";
> +    sha256 = "sha256-zFWTSOr5z75s4i9omx5EDI4FtOSc1r6jmHZHd7N5SMQ=";

```suggestion
    hash = "sha256-zFWTSOr5z75s4i9omx5EDI4FtOSc1r6jmHZHd7N5SMQ=";
```
