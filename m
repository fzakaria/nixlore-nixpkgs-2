From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Fri, 04 Dec 2020 21:55:45 +0000
Message-ID: <105175.rc536406338@nixpkgs.nixlore.dev>
In-Reply-To: <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r536406338
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +
> +## Running perl programs on the shell {#ssec-perl-running}
> +
> +When executing a Perl script, it is possible you get an error such as `./myscript.pl: bad interpreter: /usr/bin/perl: no such file or directory`. 
> +This happens when the script expects Perl to be installed at `/usr/bin/perl`, which is not the case when using Perl from nixpkgs. 
> +You can fix the script by changing the first line to:
> +
> +```ShellSession

This is a `perl` snippet.
