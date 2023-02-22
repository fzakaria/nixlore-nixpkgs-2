From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rivercarro: 0.1.4 -> 0.2.1
Date: Wed, 22 Feb 2023 10:49:43 +0000
Message-ID: <215719.rc1114157450@nixpkgs.nixlore.dev>
In-Reply-To: <215719.patch.1929e29f01f5@nixpkgs.nixlore.dev>
References: <215719@nixpkgs.nixlore.dev> <215719.patch.1929e29f01f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215719#discussion_r1114157450
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rivercarro/default.nix b/pkgs/applications/misc/rivercarro/default.nix
> @@ -4,25 +4,30 @@
> [...]
>      wayland
> +  ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    wayland-protocols
>      zig
>    ];

```suggestion
  nativeBuildInputs = [
    pkg-config
    wayland-protocols
    zig
  ];

  buildInputs = [
    river
    wayland
  ];
```
nit
