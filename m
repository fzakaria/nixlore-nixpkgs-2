From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 17:04:25 +0000
Message-ID: <217229.rc1112187876@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112149661@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112149661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112187876
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +      sha256 = "sha256-xMgdOKwWqBmw7avcioqQQrrPU1MjzlBMtNjqPfOEtDQ=";
> +    }
> +    {
> +      url = "https://github.com/yaml/libyaml";
> +      rev = "2c891fc7a770e8ba2fec34fc6b545c672beb37e6";
> +      sha256 = "sha256-S7PnooyfyAsIiRAlEPGYkgkVACGaBaCItuqOwrq2+qM=";
> +    }
> +  ];

Basically, implementing a vendoring mechanism (similar to that of Cargo) for packages that use Zigmod either inside `nixpkgs` or in Zigmod itself. Since Zigmod is a third-party package manager, and there is an official one [in the works](https://github.com/ziglang/zig/pull/14265), I'm not sure how practical it would be to create one right now.

Unless someone is really eager to start adding packages to `nixpkgs` that use Zigmod.
