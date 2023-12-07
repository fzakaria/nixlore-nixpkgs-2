From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Thu, 07 Dec 2023 08:06:10 +0000
Message-ID: <251465.rc1418534087@nixpkgs.nixlore.dev>
In-Reply-To: <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev> <251465.patch.673432ef6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#discussion_r1418534087
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/package.nix b/pkgs/by-name/vc/vcpkg-tool/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +      gzip
> +      meson
> +      ninja
> +      openssh
> +      python3
> +      zip
> +      zstd
> +    ];

```suggestion
    ] + extraRuntimeDeps;
```
