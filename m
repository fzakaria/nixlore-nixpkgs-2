From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] haskellPackages.hevm: unbreak
Date: Sun, 29 Nov 2020 00:51:29 +0000
Message-ID: <105298.rc532125155@nixpkgs.nixlore.dev>
In-Reply-To: <105298.r540426631@nixpkgs.nixlore.dev>
References: <105298@nixpkgs.nixlore.dev> <105298.r540426631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105298#discussion_r532125155
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libff/default.nix b/pkgs/development/libraries/libff/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0dczi829497vqlmn6n4fgi89bc2h9f13gx30av5z2h6ikik7crgn";
> +    fetchSubmodules = true;
> +  };
> +
> +  cmakeFlags = [ "-DWITH_PROCPS=Off" ];
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];

```suggestion
  nativeBuildInputs = [ cmake pkg-config ];
```
