From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Sun, 15 Jan 2023 18:24:42 +0000
Message-ID: <207115.rc1070660818@nixpkgs.nixlore.dev>
In-Reply-To: <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.patch.da470200dfef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1070660818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,174 @@
> [...]
> +    sasl
> +    curl
> +    xmlrpc_c
> +    pkgconfig
> +    ding-libs
> +    p11-kit
> +    python3
> +    autoconf

```suggestion
```
normally it is only required in nativeBuildInputs
