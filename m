From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] arrow-cpp: 6.0.0 -> 6.0.1
Date: Mon, 22 Nov 2021 19:56:18 +0000
Message-ID: <146823.rc754592365@nixpkgs.nixlore.dev>
In-Reply-To: <146823.patch.ebe33362a84d@nixpkgs.nixlore.dev>
References: <146823@nixpkgs.nixlore.dev> <146823.patch.ebe33362a84d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146823#discussion_r754592365
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parquet-tools/default.nix b/pkgs/tools/misc/parquet-tools/default.nix
> @@ -32,7 +32,7 @@ buildPythonApplication rec {
>        --replace 'thrift = "^0.13.0"' 'thrift = "*"' \
>        --replace 'halo = "^0.0.29"' 'halo = "*"'
>      substituteInPlace tests/test_inspect.py \
> -      --replace "parquet-cpp-arrow version 5.0.0" "parquet-cpp-arrow version 6.0.0" \
> +      --replace "parquet-cpp-arrow version 5.0.0" "parquet-cpp-arrow version 6.0.1" \

```suggestion
      --replace "parquet-cpp-arrow version 5.0.0" "parquet-cpp-arrow version ${arrow-cpp.version}" \
```
