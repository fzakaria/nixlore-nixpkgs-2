From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] femtolisp: init at 2023-07-12
Date: Thu, 13 Jul 2023 10:20:16 +0000
Message-ID: <243160.c1633968243@nixpkgs.nixlore.dev>
In-Reply-To: <243160@nixpkgs.nixlore.dev>
References: <243160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243160#issuecomment-1633968243
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Besides, lgtm
> 
> Thank you! I did have to change the meta.platforms back to just linux, there is currently an issue with getting it to compile on darwin related to endian.h include path shenanigans.

In this case, you can set `broken = stdenv.isDarwin;` inside meta.

(Well, supposing the femtolisp developers wanted it to run on Darwin...)
