From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djgpp: init at 12.2.0
Date: Sun, 11 Jun 2023 23:06:24 +0000
Message-ID: <237151.rc1225949546@nixpkgs.nixlore.dev>
In-Reply-To: <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
References: <237151@nixpkgs.nixlore.dev> <237151.patch.0eb5ca0a1e94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237151#discussion_r1225949546
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/djgpp/default.nix b/pkgs/development/compilers/djgpp/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +  GCC_VERSION = "12.1.0";
> +  GCC_VERSION_SHORT = "12.10";
> +  GMP_VERSION = "6.2.1";
> +  MPFR_VERSION = "4.1.0";
> +  MPC_VERSION = "1.2.1";
> +  AUTOCONF_VERSION = "2.69";
> +  AUTOMAKE_VERSION = "1.15.1";
> +

```suggestion
};

```

(And indent it after)
