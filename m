From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sgx-sdk: init at 2.14
Date: Tue, 20 Jul 2021 22:12:48 +0000
Message-ID: <126990.rc673528005@nixpkgs.nixlore.dev>
In-Reply-To: <126990@nixpkgs.nixlore.dev>
References: <126990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126990#discussion_r673528005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ippcrypto/default.nix b/pkgs/os-specific/linux/ippcrypto/default.nix
> @@ -0,0 +1,90 @@
> [...]
> +    python3
> +    git
> +    nasm
> +  ];
> +  dontConfigure = true;
> +  # sgx expects binutils to be under /usr/local/bin by default
> +  preBuild = ''
> +    export BINUTILS_DIR=$binutils/bin

```suggestion
    export BINUTILS_DIR=${binutils}/bin
```
