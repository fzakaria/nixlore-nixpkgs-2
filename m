From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] irods: 4.2.7 -> 4.2.11
Date: Mon, 21 Feb 2022 22:56:00 +0000
Message-ID: <161240.rc811467443@nixpkgs.nixlore.dev>
In-Reply-To: <161240.patch.00725d5dd622@nixpkgs.nixlore.dev>
References: <161240@nixpkgs.nixlore.dev> <161240.patch.00725d5dd622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161240#discussion_r811467443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6610,7 +6610,9 @@ with pkgs;
> [...]
>              libcxx = llvmPackages.libcxx;
> -            boost = boost160.override { inherit stdenv; };
> +            boost = boost17x.override { inherit stdenv; };
> +            fmt = fmt_8.override { inherit stdenv; };
> +            nanodbc_llvm = nanodbc.override { inherit stdenv; };
>              avro-cpp_llvm = avro-cpp.override { inherit stdenv boost; };
>            })
>        irods

```suggestion
    boost = boost17x.override { inherit stdenv; };
    fmt = fmt_8.override { inherit stdenv; };
    nanodbc_llvm = nanodbc.override { inherit stdenv; };
    avro-cpp_llvm = avro-cpp.override { inherit stdenv boost; };
  })
    irods
```
