From: "majiru" <majiru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] femtolisp: init at 2023-07-12
Date: Thu, 13 Jul 2023 04:17:54 +0000
Message-ID: <243160.c1633520753@nixpkgs.nixlore.dev>
In-Reply-To: <243160@nixpkgs.nixlore.dev>
References: <243160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243160#issuecomment-1633520753
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides, lgtm

Thank you! I did have to change the meta.platforms back to just linux, there is currently an issue with getting it to compile on darwin related to endian.h include path shenanigans.
