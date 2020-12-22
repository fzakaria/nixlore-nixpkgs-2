From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Tue, 22 Dec 2020 17:23:51 +0000
Message-ID: <89793.c749672459@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#issuecomment-749672459
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> -  guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix { };
> +  guile_1_8 = callPackage ../development/interpreters/guile/1.8.nix {
> +    buildPackages = buildPackages // {
> +      stdenv = gcc9Stdenv;
> +    };
> +  };
> ```

@TredwellGit `guile_1_8` builds fine with gcc10
