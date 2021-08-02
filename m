From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chia-plotter: init
Date: Mon, 02 Aug 2021 09:41:07 +0000
Message-ID: <132215.rc680826120@nixpkgs.nixlore.dev>
In-Reply-To: <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
References: <132215@nixpkgs.nixlore.dev> <132215.patch.a6581d356df2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132215#discussion_r680826120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-plotter/default.nix b/pkgs/applications/blockchains/chia-plotter/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +        hash = "sha256-tsSZTcssl8t7Nqdex4BesgQ+ACPgTdtHnJFvS9josN0=";
> +      };
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ libsodium.dev ];

```suggestion
  buildInputs = [ libsodium ];
```
that should be chosen automatically.
