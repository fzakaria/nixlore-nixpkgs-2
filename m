From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:43:05 +0000
Message-ID: <109461.rc558428969@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558428969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/ghdl.nix b/pkgs/development/compilers/yosys/plugins/ghdl.nix
> @@ -0,0 +1,31 @@
> [...]
> +    owner  = "ghdl";
> +    repo   = "ghdl-yosys-plugin";
> +    rev    = "8b3e740fef9a653a20a838f1ade475960e1d379b";
> +    sha256 = "13kpcp37r11xgqd8aksddi40a5vpzqi7p8qgyjbs99lyscyli75x";
> +  };
> +
> +  buildInputs = [ yosys readline zlib ghdl ];
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  buildInputs = [ yosys readline zlib ghdl ];
  nativeBuildInputs = [ pkg-config ];
```
