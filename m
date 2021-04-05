From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-containerregistry: init at 0.4.1
Date: Mon, 05 Apr 2021 20:48:23 +0000
Message-ID: <115875.rc607324566@nixpkgs.nixlore.dev>
In-Reply-To: <115875.patch.d75cfddd1397@nixpkgs.nixlore.dev>
References: <115875@nixpkgs.nixlore.dev> <115875.patch.d75cfddd1397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115875#discussion_r607324566
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-containerregistry/default.nix b/pkgs/development/tools/go-containerregistry/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  # NOTE: no tests
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A tool for interacting with remote images and registries";
> +    inherit (src.meta) homepage;

```suggestion
    homepage = "https://github.com/google/go-containerregistry";
```
