From: "pyrofolium" <pyrofolium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libstdcxx5, gcc throws a segmentation fault on compilation.
Date: Sun, 24 Apr 2022 16:43:35 +0000
Message-ID: <170055.c1107876379@nixpkgs.nixlore.dev>
In-Reply-To: <170055@nixpkgs.nixlore.dev>
References: <170055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170055#issuecomment-1107876379
X-GitHub-Login: pyrofolium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending line:

`/nix/store/pvn23vycg674bj6nypjcfyhqbr85rqxa-glibc-2.34-115-dev/include/sys/cdefs.h:1: internal compiler error: Segmentation fault`
