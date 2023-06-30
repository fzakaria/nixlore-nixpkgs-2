From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.LatexIndent: init at 3.21
Date: Fri, 30 Jun 2023 11:35:51 +0000
Message-ID: <229708.rc1247765916@nixpkgs.nixlore.dev>
In-Reply-To: <229708.patch.7c8e8c249874@nixpkgs.nixlore.dev>
References: <229708@nixpkgs.nixlore.dev> <229708.patch.7c8e8c249874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229708#discussion_r1247765916
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12904,6 +12904,32 @@ with self; {
> [...]
> +    preBuild = ''
> +      patchShebangs ./latexindent.pl
> +    '';
> +
> +    meta = {
> +      description = "Perl script to add indentation to LaTeX files";
> +      homepage = "https://github.com/cmhughes/latexindent.pl";
> +      license = with lib.licenses; [ gpl3Plus ];

```suggestion
      license = with lib.licenses; gpl3Plus;
```
