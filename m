From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faust: replace qt4 with qt5
Date: Tue, 11 Apr 2023 08:17:44 +0000
Message-ID: <215561.c1502889910@nixpkgs.nixlore.dev>
In-Reply-To: <215561@nixpkgs.nixlore.dev>
References: <215561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215561#issuecomment-1502889910
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GabrielDougherty Thanks, I got most of them working again.
I marked ``ConstantDetuneChorus`` as broken, since I'm still figuring out what went wrong there.
I don't understand how ``zrythm`` is related, since there is no faust dependency in it.
When I build it with ``nix-env -f $NIXPKGS -iA zrythm``, it works just fine, but it errors out when built as part of ``nixpkgs-review pr --print-result 215561``.
