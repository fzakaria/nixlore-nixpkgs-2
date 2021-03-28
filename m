From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mftrace
Date: Sun, 28 Mar 2021 18:22:52 +0000
Message-ID: <117876.c808937035@nixpkgs.nixlore.dev>
In-Reply-To: <117876@nixpkgs.nixlore.dev>
References: <117876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117876#issuecomment-808937035
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it only needs a small texlive without many packages, it might be worth adding that to `wrapProgram`.

Ok, I know which binaries are needed, I can try. If it doesn't work out, I'll add a comment.

> Is there a part that's licensed under GPLv2?

All of the python files are GPLv2 without the "any later version" text and COPYING is GPLv2. The C file has a custom free license from `xdvi`. The README claims that `mftrace` is licensed under the GPL (no version) with a generic link, but it's also a 15 years old line... I would err on the side of `gpl2Only free`.

> > I have not added a maintainer!
> 
> Besides that, you should use `platforms.all`. Then nothing should stop a pull request from being merged.

Ah, sure!

I suppose I can add myself to the maintainer list if nobody wants it. This should be a very low maintenance package anyway.

I'll send a PR in a few days, after I have time to sort out the runtime binaries issue.
