From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Sat, 23 Dec 2023 00:00:33 +0000
Message-ID: <198721.rc1435400360@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1435400360
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/adiak/default.nix b/pkgs/development/libraries/adiak/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +, shared ? !stdenv.hostPlatform.isStatic
> +}:
> +
> +# https://github.com/spack/spack/blob/develop/var/spack/repos/builtin/packages/adiak/package.py
> +
> +let
> +   onOffBool = b: if b then "ON" else "OFF";
> +   withMPI = (withMpich == true || withOpenmpi == true);

```suggestion
   withMPI = withMpich == true || withOpenmpi == true;
```
