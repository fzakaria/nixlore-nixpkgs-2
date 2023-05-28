From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtc: 1.6.1 -> 1.7.0
Date: Sun, 28 May 2023 00:12:44 +0000
Message-ID: <234527.rc1208204755@nixpkgs.nixlore.dev>
In-Reply-To: <234527.patch.8f4d39a46aae@nixpkgs.nixlore.dev>
References: <234527@nixpkgs.nixlore.dev> <234527.patch.8f4d39a46aae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234527#discussion_r1208204755
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dtc/default.nix b/pkgs/development/compilers/dtc/default.nix
> @@ -14,44 +16,61 @@
> [...]
> +      url = "https://github.com/dgibson/dtc/commit/41821821101ad8a9f83746b96b163e5bcbdbe804.patch";
> +      sha256 = "sha256-7QEFDtap2DWbUGqtyT/RgJZJFldKB8oSubKiCtLZ0w4=";
> +    })
>    ];
>  
> -  nativeBuildInputs = [ flex bison pkg-config which ]
> -    ++ lib.optionals pythonSupport [ python swig ];
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;

```suggestion
  env.SETUPTOOLS_SCM_PRETEND_VERSION = version;
```
