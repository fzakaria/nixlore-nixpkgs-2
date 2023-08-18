From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.qpsolvers: init at 3.4.0
Date: Fri, 18 Aug 2023 15:38:21 +0000
Message-ID: <244532.rc1298595989@nixpkgs.nixlore.dev>
In-Reply-To: <244532.patch.d80bf9ad96ca@nixpkgs.nixlore.dev>
References: <244532@nixpkgs.nixlore.dev> <244532.patch.d80bf9ad96ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244532#discussion_r1298595989
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "daqp";
> +    rev = "5a15a3d16731d3d50f867218c1b281567db556fd";
> +    hash = "sha256-in7Ci/wM7i0csJ4XVfo1lboWOyfuuU+8E+TzGmMV3x0=";
> +  };
> +
> +  sourceRoot = "source/interfaces/daqp-python";
> +
> +  nativeBuildInputs = [ unittestCheckHook ];

```suggestion
  nativeCheckInputs = [ unittestCheckHook ];
```
