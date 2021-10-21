From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Quickemu: Init at 2.2.6
Date: Thu, 21 Oct 2021 19:31:22 +0000
Message-ID: <142371.rc733987232@nixpkgs.nixlore.dev>
In-Reply-To: <142371@nixpkgs.nixlore.dev>
References: <142371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142371#discussion_r733987232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender-alpha/default.nix b/pkgs/applications/misc/blender-alpha/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +                  '${python39Packages.numpy}/${python.sitePackages}/numpy'
> +    '' else ''
> +      substituteInPlace extern/clew/src/clew.c --replace '"libOpenCL.so"' '"${ocl-icd}/lib/libOpenCL.so"'
> +    '');
> +
> +  cmakeFlags =
> +    [
> +      "-DWITH_ALEMBIC=ON"

```suggestion
  cmakeFlags = [
    "-DWITH_ALEMBIC=ON"
```
