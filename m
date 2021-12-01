From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmena: init at 0.2.0
Date: Wed, 01 Dec 2021 13:14:43 +0000
Message-ID: <148098.rc760171886@nixpkgs.nixlore.dev>
In-Reply-To: <148098.patch.9c5f93a473ea@nixpkgs.nixlore.dev>
References: <148098@nixpkgs.nixlore.dev> <148098.patch.9c5f93a473ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148098#discussion_r760171886
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/colmena/default.nix b/pkgs/tools/admin/colmena/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "zhaofengli";
> +    repo = "colmena";
> +    rev = "v${version}";
> +    sha256 = "sha256-WY8SYapnDcfaoLr1iFgwc9/E7xSfOFN2AvMDpk74AI8=";
> +  };
> +
> +  cargoSha256 = "sha256-ZNSg3hXWKHNQ9yHJS1qW3tFYwzU4ZDa1N0yvoGLmWns=";
> +

```suggestion

nativeBuildInputs = [ installShellFiles ];

```
