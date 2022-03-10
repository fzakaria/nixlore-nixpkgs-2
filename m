From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] txt2tags: 2.6 -> 3.7
Date: Thu, 10 Mar 2022 17:55:48 +0000
Message-ID: <163189.rc823998992@nixpkgs.nixlore.dev>
In-Reply-To: <163189.patch.b4d23589d9fc@nixpkgs.nixlore.dev>
References: <163189@nixpkgs.nixlore.dev> <163189.patch.b4d23589d9fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163189#discussion_r823998992
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/txt2tags/default.nix b/pkgs/tools/text/txt2tags/default.nix
> @@ -1,34 +1,20 @@
> [...]
> -  installPhase = ''
> -    mkdir -p "$out/bin"
> -    mkdir -p "$out/share/doc"
> -    mkdir -p "$out/share/man/man1/"
> -    sed '1s|/usr/bin/env python|${python2}/bin/python|' < txt2tags > "$out/bin/txt2tags"
> -    chmod +x "$out/bin/txt2tags"
> -    gzip - < doc/manpage.man > "$out/share/man/man1/txt2tags.1.gz"
> -    cp doc/userguide.pdf "$out/share/doc"

The github source (as opposed to the pypi) has some docs https://github.com/txt2tags/txt2tags/tree/3.7/docs though I suppose losing the docs isn't the end of the world. I just like not having to use the internet, and if possible not having to leave my terminal.

Either way up to you, looks good to me
