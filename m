From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 16:53:40 +0000
Message-ID: <241741.rc1254695158@nixpkgs.nixlore.dev>
In-Reply-To: <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.patch.c10ea61e0ead@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254695158
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/zig/build-zig-package/default.nix b/pkgs/build-support/zig/build-zig-package/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +{ strictDeps ? true
> +, nativeBuildInputs ? [ ]
> +, enableParallelBuilding ? true
> +, meta ? { }
> +
> +, zigDefaultBuildFlags ? [ "-Drelease-safe" "-Dcpu=baseline" ]
> +, zigBuildFlags ? [ "" ]

```suggestion
```
