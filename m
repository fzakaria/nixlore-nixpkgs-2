From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] caliper: init add 2.8.0
Date: Fri, 22 Dec 2023 23:58:08 +0000
Message-ID: <198721.rc1435399555@nixpkgs.nixlore.dev>
In-Reply-To: <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
References: <198721@nixpkgs.nixlore.dev> <198721.patch.3265d559d2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198721#discussion_r1435399555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/caliper/default.nix b/pkgs/development/libraries/caliper/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, withMpich ? false, mpich
> +, libunwindSupport ? true, libunwind
> +, libpfmSupport ? true, libpfm
> +, elfutilsSupport ? true, elfutils
> +, shared ? !stdenv.hostPlatform.isStatic
> +}:
> +
> +# https://github.com/spack/spack/blob/develop/var/spack/repos/builtin/packages/caliper/package.py

What is the comment supposed to tell us?
