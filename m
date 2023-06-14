From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openobserve: init at 0.6.0
Date: Wed, 14 Jun 2023 13:06:29 +0000
Message-ID: <232891.rc1229590968@nixpkgs.nixlore.dev>
In-Reply-To: <232891@nixpkgs.nixlore.dev>
References: <232891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232891#discussion_r1229590968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/zincobserve/default.nix b/pkgs/servers/search/zincobserve/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      oniguruma
> +      xz
> +      zlib
> +      zstd
> +    ] ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.Security
> +    ];

```suggestion
  buildInputs = [
    bzip2
    oniguruma
    xz
    zlib
    zstd
  ] ++ lib.optionals stdenv.isDarwin [
    darwin.apple_sdk.frameworks.CoreFoundation
    darwin.apple_sdk.frameworks.Security
  ];
```
