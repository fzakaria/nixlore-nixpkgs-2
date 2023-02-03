From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freefem: init at unstable-2023-02-27
Date: Fri, 03 Feb 2023 05:22:48 +0000
Message-ID: <214155.rc1095366215@nixpkgs.nixlore.dev>
In-Reply-To: <214155.patch.f8c7fb46d699@nixpkgs.nixlore.dev>
References: <214155@nixpkgs.nixlore.dev> <214155.patch.f8c7fb46d699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214155#discussion_r1095366215
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/freefem/default.nix b/pkgs/applications/science/physics/freefem/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +      It allows you to easily implement your own physics modules using the
> +      provided FreeFEM language. FreeFEM offers a large list of finite
> +      elements, like the Lagrange, Taylor-Hood, etc., usable in the
> +      continuous and discontinuous Galerkin method framework.
> +    '';
> +    homepage = "https://freefem.org";
> +    changelog = "https://github.com/FreeFem/FreeFem-sources/blob/master/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/FreeFem/FreeFem-sources/blob/v${version}/CHANGELOG.md";
```
