From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dt-schema: 2022.1 -> 2022.12
Date: Mon, 23 Jan 2023 23:04:56 +0000
Message-ID: <207866.rc1084659362@nixpkgs.nixlore.dev>
In-Reply-To: <207866.r1266557909@nixpkgs.nixlore.dev>
References: <207866@nixpkgs.nixlore.dev> <207866.r1266557909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207866#discussion_r1084659362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/dt-schema/default.nix b/pkgs/development/tools/dt-schema/default.nix
> @@ -7,23 +7,31 @@
> [...]
>    };
>  
> +  patches = [
> +    # Change name of pylibfdt to libfdt
> +    ./fix_libfdt_name.patch
> +  ];
> +
>    nativeBuildInputs = [ setuptools-scm git ];

```suggestion
  nativeBuildInputs = [ setuptools-scm ];
```
tested locally and not required
