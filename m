From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: 8.10.4 -> 8.10.6
Date: Sat, 14 Aug 2021 23:24:51 +0000
Message-ID: <126195.rc689003727@nixpkgs.nixlore.dev>
In-Reply-To: <126195.patch.283d62239753@nixpkgs.nixlore.dev>
References: <126195@nixpkgs.nixlore.dev> <126195.patch.283d62239753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126195#discussion_r689003727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/xattr/default.nix b/pkgs/os-specific/darwin/xattr/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Display and manipulate extended attributes";
> +    license = [ licenses.psfl licenses.mit ]; # see $doc/share/xattr/OpenSourceLicenses
> +    maintainers = [ maintainers.sternenseemann ];
> +    homepage = "https://opensource.apple.com/source/python_modules/";
> +    platforms = lib.platforms.darwin;

```suggestion
    platforms = platforms.darwin;
```
