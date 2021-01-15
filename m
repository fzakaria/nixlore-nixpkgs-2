From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] yosys: add support for loading plugins, revert symbiflow changes
Date: Fri, 15 Jan 2021 16:41:44 +0000
Message-ID: <109461.rc558428102@nixpkgs.nixlore.dev>
In-Reply-To: <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
References: <109461@nixpkgs.nixlore.dev> <109461.patch.ec1830e696fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109461#discussion_r558428102
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/yosys/plugins/bluespec.nix b/pkgs/development/compilers/yosys/plugins/bluespec.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner  = "thoughtpolice";
> +    repo   = "yosys-bluespec";
> +    rev    = "7a0c609e9b601560067c34b8ce41e89ea4a397d4";
> +    sha256 = "0xj9j5dwvq0dwqzfjd4ikmxkd28amj6d9m6ava7pwcrpjhyjnd0c";
> +  };
> +
> +  buildInputs = [ yosys readline zlib bluespec ];
> +  nativeBuildInputs = [ pkgconfig ];

```suggestion
  buildInputs = [ yosys readline zlib bluespec ];
  nativeBuildInputs = [ pkg-config ];
```
