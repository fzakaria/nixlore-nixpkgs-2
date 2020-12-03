From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] #104970: Update and rename perl.xml to perl.md
Date: Thu, 03 Dec 2020 06:24:55 +0000
Message-ID: <105175.rc534725604@nixpkgs.nixlore.dev>
In-Reply-To: <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
References: <105175@nixpkgs.nixlore.dev> <105175.patch.9d7082950b5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105175#discussion_r534725604
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/perl.section.md b/doc/languages-frameworks/perl.section.md
> @@ -0,0 +1,179 @@
> [...]
> +  preConfigure = ''
> +    echo "LIB = ${db.out}/lib" > config.in
> +    echo "INCLUDE = ${db.dev}/include" >> config.in
> +  '';
> +}
> +```
> +
> +Dependencies on other Perl packages can be specified in the ´buildInputs´ and ´propagatedBuildInputs´ attributes.

Somehow backticks got turned to forward ticks.
