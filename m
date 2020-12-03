From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Thu, 03 Dec 2020 06:34:26 +0000
Message-ID: <105175.rc534734708@nixpkgs.nixlore.dev>
In-Reply-To: <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r534734708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +  '';
> +};
> +```
> +
> +This will remove the `-I` flags from the shebang line, rewrite them in the `use lib` form, and put them on the next line instead.
> +This function can be given any number of Perl scripts as arguments; it will modify them in-place.
> +
> +## Generation from CPAN {#ssec-generation-from-CPAN}

This section and the one below previously belonged under “Packaging Perl programs”. Is this change intentional?
