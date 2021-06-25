From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libint: init at 2.6.0
Date: Fri, 25 Jun 2021 17:05:10 +0000
Message-ID: <128083.rc658913740@nixpkgs.nixlore.dev>
In-Reply-To: <128083.patch.0c189519c484@nixpkgs.nixlore.dev>
References: <128083@nixpkgs.nixlore.dev> <128083.patch.0c189519c484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128083#discussion_r658913740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libint/default.nix b/pkgs/development/libraries/libint/default.nix
> @@ -0,0 +1,77 @@
> +{ lib, stdenv, fetchFromGitHub, autoconf, automake, libtool
> +, python3, perl, gmpxx, mpfr, boost, eigen, gfortran
> +, enableFMA ? false
> +} :

```suggestion
}:
```
