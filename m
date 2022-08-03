From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 03 Aug 2022 21:29:44 +0000
Message-ID: <183099.rc937154424@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.7a7f1ae4540e@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.7a7f1ae4540e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937154424
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-NeUG6PFI2eTwq5SNtAB6ZMA1M3z1JmMND29V9/O5sgw=";
> +  };
> +
> +  native = rustPlatform.buildRustPackage {
> +    name = name + "-native";

```suggestion
    name = "${pname}-${version}-native";
```
