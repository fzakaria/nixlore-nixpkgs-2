From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb: 1.8.10 -> 1.10.0
Date: Thu, 20 Oct 2022 21:27:30 +0000
Message-ID: <196725.rc1001132703@nixpkgs.nixlore.dev>
In-Reply-To: <196725.patch.c70eefac4ef3@nixpkgs.nixlore.dev>
References: <196725@nixpkgs.nixlore.dev> <196725.patch.c70eefac4ef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196725#discussion_r1001132703
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/influxdb/default.nix b/pkgs/servers/nosql/influxdb/default.nix
> @@ -1,17 +1,81 @@
> [...]
> -    sha256 = "sha256-PErAxRpSi1Kk6IpEAhsUSxCGYeY4p6bbhwLdbRB0M00=";
> +    sha256 = "sha256-BMHR9EdYC+8oA0he7emzBRmNnHn15nO/5NqsLcr+R0k=";
>    };
>  
> -  vendorSha256 = "sha256-jgAbEWXL1LYRN7ud9ij0Z1KBGHPZ0sRq78tsK92ob8k=";
> +  vendorSha256 = "sha256-AY04cmfg7vbrWR4+LBuCFYqBgQJBXlPpO+2oj0qqjM4=";
> +
> +  nativeBuildInputs = [ bash pkg-config ];

Not sure why bash is needed here? Might want to use `patchShebangs`?
