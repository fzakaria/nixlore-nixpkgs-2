From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stunnel does not serve old archives on their website
Date: Wed, 09 Nov 2022 09:22:53 +0000
Message-ID: <200288.c1308456869@nixpkgs.nixlore.dev>
In-Reply-To: <200288@nixpkgs.nixlore.dev>
References: <200288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200288#issuecomment-1308456869
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.stunnel.org/downloads.html lists:

> Code Repositories
>
>  - North America
>      - Home site (Newark, NJ, US)
>        https://www.stunnel.org/archive/
>        `rsync rsync.stunnel.org::stunnel`
>  - Europe
>      - usenix.org.uk (London, UK)
>        https://www.usenix.org.uk/mirrors/stunnel/
>      - NLUUG (Amsterdam, Netherlands)
>        https://ftp.nluug.nl/pub/networking/stunnel/
>        `rsync ftp.nluug.nl::stunnel`

and, for example, https://www.stunnel.org/archive/5.x/stunnel-5.63.tar.gz exists.

Maybe add one or more archive/mirror URLs, e.g. as done here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/tor-browser-bundle-bin/default.nix#L97-L98
