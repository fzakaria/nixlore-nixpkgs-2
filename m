From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mftrace
Date: Sun, 28 Mar 2021 17:09:33 +0000
Message-ID: <117876.c808926060@nixpkgs.nixlore.dev>
In-Reply-To: <117876@nixpkgs.nixlore.dev>
References: <117876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117876#issuecomment-808926060
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have left it out so that it works with any installed texlive, but it's also broken if there is none, is that ok?

If it only needs a small texlive without many packages, it might be worth adding that to `wrapProgram`.

> licenses: gpl2-only, free

Is there a part that's licensed under GPLv2?

> I have not added a maintainer!

Besides that, you should use `platforms.all`. Then nothing should stop a pull request from being merged.
