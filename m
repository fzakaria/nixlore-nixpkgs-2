From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recoll: refactor and 1.24.5 -> 1.27.12
Date: Tue, 24 Nov 2020 04:58:12 +0000
Message-ID: <104699.rc529203251@nixpkgs.nixlore.dev>
In-Reply-To: <104699.patch.3ec7527f6e75@nixpkgs.nixlore.dev>
References: <104699@nixpkgs.nixlore.dev> <104699.patch.3ec7527f6e75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104699#discussion_r529203251
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
> @@ -1,60 +1,88 @@
> [...]
> +        substituteInPlace $f --replace '"tar"'       '"${lib.getBin gnutar}/bin/tar"'
> +        substituteInPlace $f --replace '"unzip"'     '"${lib.getBin unzip}/bin/unzip"'
> +        substituteInPlace $f --replace '"xls2csv"'   '"${lib.getBin catdoc}/bin/xls2csv"'
> +        substituteInPlace $f --replace '"xsltproc"'  '"${lib.getBin libxslt}/bin/xsltproc"'
> +        substituteInPlace $f --replace '"unrtf"'     '"${lib.getBin unrtf}/bin/unrtf"'
> +        substituteInPlace $f --replace '"untex"'     '"${lib.getBin untex}/bin/untex"'
> +        substituteInPlace $f --replace '"wpd2html"'  '"${lib.getBin libwpd}/bin/wpd2html"'
> +        substituteInPlace $f --replace /usr/bin/perl   ${lib.getBin perl}/bin/perl

Deleted a bunch of whitespace, but then added 2 spaces :)
