From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_2-dev: init at dev.go2go branch
Date: Thu, 24 Dec 2020 21:56:18 +0000
Message-ID: <107538.rc548753948@nixpkgs.nixlore.dev>
In-Reply-To: <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
References: <107538@nixpkgs.nixlore.dev> <107538.patch.fd6f76bf9bb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107538#discussion_r548753948
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
> @@ -0,0 +1,262 @@
> [...]
> +  src = fetchgit {
> +    url = https://go.googlesource.com/go;
> +    rev = "abe4d3dce12252ed09216eaa67b7dab8c8922537";
> +    sha256 = "sha256:1d46w8426148q81fvrifx9glgn402jvf29n44i8j8g1pvzkfckh6";
> +  };
> +
> +  # perl is used for testing go vet
> +  nativeBuildInputs = [ perl which pkgconfig patch procps ];

```suggestion
  nativeBuildInputs = [ perl which pkg-config patch procps ];
```
