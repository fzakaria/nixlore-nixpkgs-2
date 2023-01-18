From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: don't use libxcrypt on FreeBSD
Date: Wed, 18 Jan 2023 16:33:00 +0000
Message-ID: <211406.c1387357075@nixpkgs.nixlore.dev>
In-Reply-To: <211406@nixpkgs.nixlore.dev>
References: <211406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211406#issuecomment-1387357075
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we knock out `libxcrypt` across the board with FreeBSD?

I thought about that, but I don't think we should.  Given that libxcrypt is in FreeBSD Ports, there must be a reason to want it.
