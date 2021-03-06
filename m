From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lrzip: 0.640 -> 0.641
Date: Sat, 06 Mar 2021 04:32:51 +0000
Message-ID: <115224.rc588830848@nixpkgs.nixlore.dev>
In-Reply-To: <115224.patch.e0ba4d7673a6@nixpkgs.nixlore.dev>
References: <115224@nixpkgs.nixlore.dev> <115224.patch.e0ba4d7673a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115224#discussion_r588830848
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lrzip/default.nix b/pkgs/tools/compression/lrzip/default.nix
> @@ -1,12 +1,12 @@
> [...]
>  
>    src = fetchurl {
>      url = "http://ck.kolivas.org/apps/lrzip/${pname}-${version}.tar.xz";
> -    sha256 = "175466drfpz8rsfr0pzfn5rqrj3wmcmcs3i2sfmw366w2kbjm4j9";
> +    sha256 = "0ziyanspd96dc3lp2qdcylc7aq8dhb511jhqrhxvlp502fjqjqrc";
>    };
>  
>    buildInputs = [ zlib lzo bzip2 lz4 nasm perl ];

```suggestion
  buildInputs = [ bzip2 lz4 lzo nasm perl zlib ];
```
