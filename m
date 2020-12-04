From: "StefanSchroeder" <StefanSchroeder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Fri, 04 Dec 2020 21:26:44 +0000
Message-ID: <105175.rc536389143@nixpkgs.nixlore.dev>
In-Reply-To: <105175.rc534734708@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.rc534734708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r536389143
X-GitHub-Login: StefanSchroeder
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

No, it was not intentional. When looking at the XML source it's difficult to keep track of this kind of detail. It's fixed by increasing the section level from '##' to '###'. Hope that's supported.
