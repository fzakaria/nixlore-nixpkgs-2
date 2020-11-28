From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Sat, 28 Nov 2020 16:05:00 +0000
Message-ID: <105175.rc532055527@nixpkgs.nixlore.dev>
In-Reply-To: <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r532055527
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
> +    };
> +  };
> +```
> +
> +The output can be pasted into `pkgs/top-level/perl-packages.nix` or wherever else you need it.
> +
> +## Cross-compiling modules

```suggestion
## Cross-compiling modules {#ssec-perl-cross-compilation}
```
